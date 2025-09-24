From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Wed, 24 Sep 2025 16:53:10 +0000
Message-ID: <421125.c3329855998@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3329855998
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > definitely not, `lib.guessPackageUrl` may work inside nix, but not outside.
>
> You need a Nix evaluator to compute `drv.meta.purl` just as you would for `lib.guessPackageUrl drv`.

OK, do you request people to rewrite their coding to better orchestrate nixpkgs from outside, rather than putting this information into the location where it should belong and where it will get maintained? Example: jq, fetchurl is used and pURL is pkg:github/jqlang/jq...

Why do you want to have different processes for CPE and for pURL within nixpkgs?

You are just referring that all information would be generate-able. It is anyhow required to put some additional meta attributes to drv.meta, because they are not present as of today. Can you please checkout https://github.com/NixOS/nixpkgs/blob/a31d0336f75e38f71802c8acc127f5c0a4eeeb38/pkgs/top-level/perl-packages.nix#L143-L146 ?
The CPAN author id is not present in an accessible way, this is required for the pURL.

--
>
> > All items additional to `purl` are manually entered ones.
>
> Seems like a bad solution, potentially having known to be bad meta data you can't get rid of.

You can get rid of them, does the following resolve your doubts?

You can either specify the purlParts on your own, which stops inheritance of the already generated `drv.src.meta.identifiers.purl` and `drv.src.meta.identifiers.purls`
```
    meta = {
      identifiers.purlParts = {
        type = "cpan";
        spec = "OALDERS/HTTP-Message@${version}";
      };
    };
```
OR if someone does not agree with the default and would like to have something on top:
```
    src = fetchFromGithub;

    meta = {
      identifiers = rec {
        purl = "pkg:gnu/gcc@${version}";
        purls = [
          purl
          src.meta.identifiers.purl
        ]
    };
```
--
>
> > I would like to highlight the reverse engineering problem above. How do you want to detect vulnerabilities inside pinned versions like this: https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/pd/pdm/package.nix#L15-L21 ?
>
> How would you detect this even with your change? The hard part is not scanning for it, but knowing where to look for this derivation since it is not exposed as a normal attribute.

the theory is https://nmattia.com/posts/2019-10-08-runtime-dependencies/

I may describe the target state, and how we can get to it. If parts of this are missing, people can still benefit with pURL's as of today:

Tools like sbomnix query the dependency graph of nix, kind of "nix derivation show -r .....". With this you will have the pinned version included into the tree. BUT you lose all of the meta information.

The output is something like this, describing every derivation of the runtime dependency including string-context-based dependencies (if you like even every derivation of the buildtime dependencies)
https://github.com/user-attachments/assets/6cf10750-5e8a-4212-9596-e9c83dbcecf0

There were proposals to include all meta informations into the drv file, which would solve the issue, but comes at a extreme high cost of rebuilds. Later the following PR was proposed: https://github.com/NixOS/nixpkgs/pull/420575

Once you combine tools like sbomnix or genealogos with pURL and meta informations preserved, you can always determine the SBOM, even without having nixpkgs locally available (because usually you need to query an attribute to get the information).

With the pURL PR being merged and without meta information preservation, e.g. genealogos can still remove their way of guessing which attribute to consider.
State as of today: If they find drv.src AND understand the internals, they can guess the pURL - which works for a small amount of cases but not on a big level (e.g. not for perl)
https://github.com/tweag/genealogos/blob/a8c7de17f2b42dbb0ca20233de9a01b5b2ece48b/genealogos/src/bom/cyclonedx.rs#L344-L351

Background: They gather informations based on the theory outlined in https://nmattia.com/posts/2019-10-08-runtime-dependencies/ , once they recursively went through all dependencies / string contexts they have at least a way to query drv.src / drv.meta - (still with a extreme high cost of doing this pre-analysis which takes xx minutes)

Once the meta preservation is present, the analysis of genealogos (or e.g. nixtract) is extremely fast, nixpkgs source is not required for this anymore.

In order to answer your question, the end result for the references lib resolveconf looks like:

https://github.com/user-attachments/assets/6dda50d1-a696-49f2-abb3-2a3aea68eafc

--

> The only way to deal with that is to write [special tools](https://code.tvl.fyi/tree/users/sterni/nixpkgs-crate-holes/default.nix) that make assumptions that a certain subset of nixpkgs adheres to certain conventions.

thats what genealogos does as of today. Therefore this PR was raised to provide an interface where people can rely on and help with valid prefilled values.

--
>
> How _would_ adding `purl` next to `homepage` in `meta` solve the problem you are linking?

homepage != origin of source

Lets quote @FliegendeWurst , https://github.com/NixOS/nixpkgs/pull/396587#issuecomment-2804640698
> src URLs are the _only_ way to go with nixpkgs. (Or, to be more precise, you must consider all fixed-output derivations.)

--
> > Who said that there is just a single entity using this feature? As outlined, big companies have obligations to scan their installations regardless of the nixpkgs security tracker in different ways: license, vulnerability, operational risk (e.g. is this software still maintained, ....).
>
> The needs of any number of “big companies” don't represent the needs of Nixpkgs users and, more importantly, maintainers, is my point.

Fair point, but both interests need to get considered. Big companies may be able to sponsor at least the same level of changes to the ecosystem, or they can even make maintainers aware of active vulnerabilities. Thats what we plan to do and did already, if we have software in our SBOM which is vulnerable, based on our usage of this proprietary db which we feed with our SBOM. Normal users do not have access to this paid proprietary database and we would love to give something back as well.

--
> > question: @sternenseemann Can you please come up with a concrete proposal how vulnerabilities like https://nvd.nist.gov/vuln/detail/CVE-2025-8714 should get detected (without CPE / pURL) and what you propose in order to solve the reverse engineer problems outlined above? Or would you agree that the purl approach in this PR solves actual problems (or parts of it) and is reasonable with the provided information above?
>
> Aren't you saying that the problem is that the vulnerability data _lacks_ CPE info, allowing one to easily match this vulnerability? How would this meta data help us if the vulnerability report doesn't contain it?

CPE need to get allocated with a formal process. pURL are valid without such formal process. As a software vendor, people do not want to go formal processes, they would like to get supported. pkg:github/org/repo helps people by giving them an identifier which is understandable and valid by default.

--
> Why isn't conventional matching on package name and version connecting the dots with something as pedestrian as postgresql? You'll have to explain that to me.

formal process of requesting a CPE? A CPE is valid for a single version combination to my understanding

--
> I don't have a problem with having purl or CPE meta data (though I have my reservations about the purl design – whatever). I just disagree we should guess purls _at all costs_. I much rather would have maintainers add this information manually after verifying it – like it works for `meta.cpeParts` (which we already have?!).

They are not being guessed, they are valid and follow the schema of the individual type. Where do you see guessing?
