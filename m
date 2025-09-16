From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 16 Sep 2025 07:17:37 +0000
Message-ID: <421125.c3296147968@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3296147968
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (My primary concern is whether this could increase maintenance version, e.g., due to false positives from packages that are fixed or create a false sense that a package is not vulnerable when one of its FOD-based dependencies is.)

It would be good to focus on the code change here.

However lets deep dive shortly into your question:

pURL's use cases are not only vulnerability tracking, it's about SBOM and cross-checking informations. pURL's share some overlaps with CPE but this is not a problem as they both do what they are intended for.
- Imagine a GPL software is added to nixpkgs, whereas the license is inserted as MIT. A company which may run into license lawsuits may want to get the license information cross-verified, before using it. They can not cross-verify without identifier which is available in a cross-verification database.
- CPE are identifier which need to get requested, sometimes versions come and go without associated CPE. Most of the time CPE are requested once an active CVE is to get published. If you want to upload data to a system, you would like to be able to upload without active vulnerability for your specified version. Most of the software being published e.g. on github.com does not have a CPE.
- "Once the vulnerability is fixed, the pURL would remain pkg:github/jq/jq@jq-1.7.1 because nixpkgs applied a patch to fix it," There is a discussion about pURL's which point to a nix store, e.g. https://github.com/package-url/purl-spec/pull/314 `pkg:nix/systemd@255.6?drvpath=/nix/store/r34i4md1cmc19392zbbp9ya5nmd0av0k-systemd-255.6.drv&output=dev`. This has to get implemented on both sides, 1) pURL spec and 2) system which may receive uploads and processes them. This is definitely a V2 feature and may address your concern of false positives / true positives. The consumer / the one generating the SBOM may decide on their own what they prefer: CPE or pURL approach. Right now we choose pURL with a slight chance of true positives which are still marked as vulnerable (even with a patch) and may require 5-10 minute of limited research (e.g. search.nixos.org, show derivation, text search for CVE pattern) - but this gives us other advantages (as outlined above)

An end result example without CPE involvement may look like this:

https://github.com/user-attachments/assets/ff123130-783e-45ae-aa38-81ceb00bbcf7
