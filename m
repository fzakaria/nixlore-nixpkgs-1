From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CPEs in package metadata for better vulnerability tracking
Date: Wed, 06 Nov 2024 12:53:44 +0000
Message-ID: <354012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354012
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should add a new standardized `meta` field called `cpe` that will contain a CPE (Common Platform Enumeration) string.

## Why it's useful to have this

This enables tools like [bombon](https://github.com/nikstur/bombon) that create SBOMs from arbitrary Nix derivations to insert this CPE for each package into the SBOM to enable (better) vulnerability tracking.

SBOMs that contain CPEs can be used to scan for vulnerabilities by tools like [DependencyTrack](https://docs.dependencytrack.org/analysis-types/known-vulnerabilities/), [Grype](https://github.com/anchore/grype?tab=readme-ov-file#supported-sources), or [nvdtools](https://github.com/facebookincubator/nvdtools)

This will also help Nixpkgs' upcoming security tracker.

## Why we cannot automatically generate identifiers

- [sbomnix](https://github.com/tiiuae/sbomnix) automatically generates CPEs and [bombon](https://github.com/nikstur/bombon) automatically generates PURLs.
- Automatically generating identifiers means guessing them (from pname, version, etc.) which is not sufficient for accurate vulnerability tracking.
- Manually specifying them is the only way to achieve accurate enough results for useful tracking

## Why CPEs over other identifiers

- There are three main contender schemes: CPE, PURL, SWID
- Compared to other identifiers (e.g. PURL or SWID), CPEs are canoncial. They are determined by the [NVD (National Vulnerability Database)](https://nvd.nist.gov/) maintained by NIST. This makes it easy for contributors to manually determine the correct CPE (by [searching the NVD](https://nvd.nist.gov/products/cpe/search)) and add it to the metadata of a package.
- CPEs do not depend on ecosystems (unlike PURL which requires a `type` field that identifies the package ecosystem, e.g. Debian or Fedora).
- SWID seems to be hardly used and there is no CVE source that can actually be searched via SWIDs.

## Implementation

I envision this to be an **optional** meta field. Something that maintainers who care about security can add but that does not have to be included. This field should be added to important packages over time by people that care about this information. I do not want this to be a hard requirement for new packages.

We could either populate this field directly by strings or add a library function (e.g. `lib.mkCPE`) that converts an attrset to the string representation.

Option 1:

```nix
meta = {
  cpe = "cpe:2.3:a:systemd_project:systemd:253:-:*:*:*:*:*:*";
};
```

Option 2:

```nix
meta = {
  cpe = lib.mkCPE {
    vendor = "systemd_project";
    product = pname;
    inherit version;
  };
};
```

Example CPE strings for systemd, glibc, openssl:

```
cpe:2.3:a:systemd_project:systemd:253:-:*:*:*:*:*:*
cpe:2.3:a:gnu:glibc:2.39:*:*:*:*:*:*:*
cpe:2.3:a:openssl:openssl:3.0.1:*:*:*:*:*:*:*
```

## People that showed interest in this idea

@Mic92 @Lassulus @RaitoBezarius @arianvp @blitz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354012
