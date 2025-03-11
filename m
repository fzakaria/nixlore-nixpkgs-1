From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eigen_3_4_0: init at 3.4.0, migrate eigen{,2,_3_4_0} to by-name
Date: Tue, 11 Mar 2025 22:48:08 +0000
Message-ID: <389101.rc1990229567@nixpkgs.nixlore.dev>
In-Reply-To: <389101.patch.c9bcec080d0b@nixpkgs.nixlore.dev>
References: <389101@nixpkgs.nixlore.dev> <389101.patch.c9bcec080d0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389101#discussion_r1990229567
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigen_3_4_0/package.nix b/pkgs/by-name/ei/eigen_3_4_0/package.nix

My thinking was that `fetchpatch {}` could just go behind `optionals (versionAtMost finalAttrs.version "3.4.0")` (where `versionAtMost = flip versionAtLeast`, unless I'm confusing myself) in the `eigen3` expression and then we'd just `callPackage` twice or use `overrideAttrs` in `all-packages.nix` (or when defining `eigenVersions` if we were doing that)
