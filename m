From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Thu, 22 May 2025 15:14:14 +0000
Message-ID: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `identifiers` attr to `meta` attribute with following attrs:

* `cpe` with the full CPE string when available
* `cpeParts` with the destructured CPE string, allowing to override it whenever needed
* `v1` attribute set with `cpe` and `cpeParts` from above and a guarantee of a backwards-compatible interface

Also add `vendor` part as an example to packages: `hello`, `gcc`, `clang`.

Related issue: https://github.com/NixOS/nixpkgs/issues/354012

This is the first step towards adding software identifiers to Nixpkgs. See [issue](https://github.com/NixOS/nixpkgs/issues/354012) for the discussion.

Here's my summary of the discussion and decisions made here:

Proposal
## Interested actors

* Nixpkgs authors
  * want to provide necessary details with as little effort as possible
* Nixpkgs consumers
  * want to be able to use external tools to find known vulnerabilities
* Tools
  * SBOM generators (bombon, sbomnix)
    * want to use less heuristic, more precision for identifiers in generated SBOMs
  * Security tracker
    * wants to match identifiers against external vulnerability databases, avoid heuristics
    * wants to provide tools to enrich Nixpkgs with more data and more precision (detect inconsistencies, generate PRs)
    * wants to become a point of contact with external vulnerability databases, providing them with more data

## Options

### Identifier types

It seems that the most common identifier formats are CPE and PURL.

#### CPE

CPE comes from NIST, with the official list of CPE names maintained in NVD.

CPE looks like `cpe:2.3:a:gnu:glibc:2.40:1::::::` with parts meaning:

* *CPE version* - current version of CPE is `2.3`
* *part* - `a` for "application"
* *vendor* - can point to the source of the package, or to Nixpkgs itself
* *product* - name of the package
* *version* - version of the package
* *update* - name of the latest update, can be a patch version as in the example
* *edition* - any additional specification about the version
* many more fields that seem to be generally unused for software

CPE allows to be very specific, but requires knowledge about vendor and the versioning process of the software to match NVD data.

NVD attaches CPE identifiers to CVE entries, but this mapping is by no means full. Some CVE entries have no CPE, some have strangely formatted ones.

If we maintain a good list of CPE identifiers of our own, we could influence NVD to make CVE database better in this regard.

#### PURL

PURL stand for "package URL" (not "persistent URL" from 1990s). They are [adopted](https://github.com/package-url/purl-spec/blob/main/ADOPTERS.rst) by many SBOM replated tools and [OSV database](https://osv.dev/).

PURLs look like `pkg:deb/debian/curl@7.50.3-1?arch=i386&distro=jessie`, with mandatory parts:

* `pkg:` is the URL schema
* *type* - comes from the [list of known PURL types](https://github.com/package-url/purl-spec/blob/main/PURL-TYPES.rst) and defines what namespace and qualifiers mean.
* *namespace* - whatever the type requires, for example, it can be empty or point to a specific repository
* *name* - name of the package
* *version* - version of the package, in type specific format
* *qualifiers* - depend on the type

While PURLs are less specific, they can be derived completely from the information about package sources.

### Structuring

We can write and present identifiers either just as a whole string (e.g. in `hello.meta.cpe` or `hello.meta.purl`), providing authors with functions to generate appropriate values, for example:
```
drv = stdenv.mkDerivation (finalAttrs: {
  pname = "foo";
  version = "1.2.3";
  ...
  meta.cpe = lib.mkCPE finalAttrs {vendor = "foo_upstream";};
})

drv.meta.cpe => "cpe:2.3:a:foo_upstream:foo:1.2:3::::::"
```
The other option is to destructure these values both on input and on output and make all generation logic implicit in `mkDerivation`, for example:
```
drv = stdenv.mkDerivation (finalAttrs: {
  pname = "foo";
  version = "1.2.3";
  ...
  meta.cpeParts.vendor = "foo_upstream";
})

drv.meta.cpe => "cpe:2.3:a:foo_upstream:foo:1.2:3::::::"
drv.meta.cpeParts => {
  vendor = "foo_upstream";
  product = "foo";
  version = "1.2";
  update = "3";
}
```
In both cases Nixpkgs authors would be able to provide just the information that cannot be correctly derived from other arguments.

Consumers that want to match these identifiers against upstream databases would only need the final identifier available. However, in cases when direct matching doesn't yield gooed enough results, they might rely on heuristics that require identifier's consituent parts. Both formats are easy to parse, but it can be benefitial to not have to do this additional step.

Tools like Security Tracker want to be able to update these identifiers in Nixpkgs. Finding the place to edit necessary part seems to be easier in the second example.

### Versioning

Consumers that have to support multiple versions of Nixpkgs, want to distinguish which set of fields they can expect to read and write in Nixpkgs. Currently this is not supported anywhere, but we could start with namespacing package identifiers with their own version. For example:
```
drv = stdenv.mkDerivation (finalAttrs: {
  pname = "foo";
  version = "1.2.3";
  ...
  meta.tracking-information.v1.cpeParts.vendor = "foo_upstream";
})

drv.meta.tracking-information.v1.cpe => "cpe:2.3:a:foo_upstream:foo:1.2:3::::::"
```
Note that this forces versioning on Nixpkgs authors as well as consumers, which increases cognitive load while writing package definitions (which version do I need to write? are there other versions? what do I need to do to support them?). Neither Nixpkgs authors nor "single-version" Nixpkgs consumers (ones that don't collect data over multiple Nixpkgs versions) benefit from such versioning.

We could provide a stable versioned output for this information while keeping input simple:
```
drv = stdenv.mkDerivation (finalAttrs: {
  pname = "foo";
  version = "1.2.3";
  ...
  meta.tracking-information.cpeParts.vendor = "foo_upstream";
})

drv.meta.tracking-information.cpe => "cpe:2.3:a:foo_upstream:foo:1.2:3::::::"
drv.meta.tracking-information.v1.cpe => "cpe:2.3:a:foo_upstream:foo:1.2:3::::::"
```
In this example `tracking-information.v1` would be always backwards-compatible, providing fields like `cpe`, `cpeParts`, `purl`, `purlParts` and possible some new ones in the future.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/409797
base-commit: b5d48d2918c7cc3757cf644b4ad9da8c0ea725ac
