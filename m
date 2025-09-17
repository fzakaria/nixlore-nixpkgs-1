From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Wed, 17 Sep 2025 12:17:20 +0000
Message-ID: <421125.c3302720490@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3302720490
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It feels like a mistake to me to infer `pkg.meta.identifiers.purl` from `pkg.src.meta.identifiers.purl` because then we lose the ability to describe a vulnerability is fixed. Which is important with the introduction of the nixpkgs vulnerability tracker.

The original PR content / description of this was about "adjusted CPE implementation" + "pURL implementation". CPE implementation was handled in another PR and therefore I removed the CPE parts here - but kept the reasons for backporting to benefit from vulnerability scans (to at least detect that there is a vulnerability which requires INITIAL action).
You are talking about continuous and independent security scans of different involved parties. If there is one security scan, the nixpkgs vulnerability tracker, it will alert and the maintainer could theoretically silence the alert once patched. This requires that CVE have the pURL property attached (which is not used as of today, see recent referenced PR above). I have the impression that diff patching is the minority and that most of the time a new version is consumed (e.g. a new patch level version containing the fix from the software vendor).

> It feels like a mistake to me to infer `pkg.meta.identifiers.purl` from `pkg.src.meta.identifiers.purl` because then we lose the ability to describe a vulnerability is fixed. Which is important with the introduction of the nixpkgs vulnerability tracker.

why? SBOM contain either runtime dependencies or runtime & buildtime dependencies. CVE-2025-1337.patch / fetchpatch is getting marked as derivation / file, therefore it is part of the buildtime dependency SBOM. With this in place, you can easily determine that CVE-2025-1337 is present for drv.src.meta (the source of trough by default) and fixed by drv.meta, because drv depends on CVE-2025-1337.patch.drv.

Please keep in mind that pURL main intentions are not vulnerability tracking, it is an attempt to standardize existing approaches to reliably identify and locate software packages.
