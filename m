From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Thu, 02 Jan 2025 17:05:12 +0000
Message-ID: <366528.rc1901082382@nixpkgs.nixlore.dev>
In-Reply-To: <366528.rc1900929138@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.rc1900929138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1901082382
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix

I promised to stop posting confusing messages, feel free to dismiss this reply

Ah, right, un-structuredAttrs do make overrides harder, but I rather meant that even if you assume that lists are always lists and attrsets are always attrsets (instead of being strings in 10 derivations out of 100_000), the `overrideAttrs` approach still results in very deep expressions and breaks composability; https://discourse.nixos.org/t/infuse-nix-deep-override-attrs-generalizes-pipe-and-recursiveupdate/ and https://discourse.nixos.org/t/drv-parts-configure-packages-like-nixos-systems/23629 attempt to address this specifically, by exposing a declarative interface instead of the point-ful functional style
