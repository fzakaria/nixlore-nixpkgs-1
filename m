From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libFreeImage: init at 0-unstable-2024-11-28
Date: Wed, 27 Aug 2025 13:36:51 +0000
Message-ID: <408683.c3228245276@nixpkgs.nixlore.dev>
In-Reply-To: <408683@nixpkgs.nixlore.dev>
References: <408683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408683#issuecomment-3228245276
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello,
> 
> What is the intended use case for this library?
> 
> FreeImage is no longer actively maintained upstream, and this fork does not appear to be maintained either. From a security perspective, FreeImage is somewhat of a landmine, and none of the recently (for a loose definition of "recent") reported vulnerabilities seem to have been addressed in this fork. While supporting fewer image formats may reduce the attack surface, this fork is likely still vulnerable to issues such as [CVE-2024-28573](https://github.com/advisories/GHSA-rrf2-65m6-wmqp).
> 
> https://github.com/NixOS/nixpkgs/blob/e6969fefc950eccf2939274f332d3f3d4f7b9d6b/pkgs/by-name/fr/freeimage/package.nix#L117
> 
> For the health of the nixpkgs package set, we should avoid introducing new packages with unfixed security issues. At the very least, they should be tagged with `knownVulnerabilities`.

I respect your point of view. On the other Hand, gz-sim, the gui of Gazebo won't be buildable without this Package, as you can see in the corresponding [`package.xml`](https://github.com/gazebosim/gz-sim/blob/gz-sim10/package.xml). That is why I consider it a necessary evil in this particular case.
