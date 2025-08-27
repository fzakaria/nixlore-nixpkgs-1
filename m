From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libFreeImage: init at 0-unstable-2024-11-28
Date: Wed, 27 Aug 2025 13:30:50 +0000
Message-ID: <408683.r3159811414@nixpkgs.nixlore.dev>
In-Reply-To: <408683@nixpkgs.nixlore.dev>
References: <408683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408683#pullrequestreview-3159811414
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello,

What is the intended use case for this library?

FreeImage is no longer actively maintained upstream, and this fork does not appear to be maintained either. From a security perspective, FreeImage is somewhat of a landmine, and none of the recently (for a loose definition of "recent") reported vulnerabilities seem to have been addressed in this fork.
While supporting fewer image formats may reduce the attack surface, this fork is likely still vulnerable to issues such as CVE-2024-28573.

https://github.com/NixOS/nixpkgs/blob/e6969fefc950eccf2939274f332d3f3d4f7b9d6b/pkgs/by-name/fr/freeimage/package.nix#L117

For the health of the nixpkgs package set, we should avoid introducing new packages with unfixed security issues. At the very least, they should be tagged with `knownVulnerabilities`.
