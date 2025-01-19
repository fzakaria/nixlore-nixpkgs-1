From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs-flake: enable flakes in systems built from flakes, make ISO behave well
Date: Sun, 19 Jan 2025 08:46:29 +0000
Message-ID: <374460.rc1921502410@nixpkgs.nixlore.dev>
In-Reply-To: <374460.rc1921415653@nixpkgs.nixlore.dev>
References: <374460@nixpkgs.nixlore.dev> <374460.rc1921415653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374460#discussion_r1921502410
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs-flake.nix b/nixos/modules/misc/nixpkgs-flake.nix

the reason this isn't done is because you need at least one level of indirection to the store path via symlink, registry file or whatever. the nixPath config setting works by getting injected into the environment which means it won't correctly get changed immediately everywhere when you switch system closures. yes, there could be a symlink somewhere including in the top level system derivation and then go through /run/current-system. but also flakes can't be pointed at a channel, e.g., because their name is wrong which would trigger https://github.com/NixOS/nix/issues/7075

infinite bugs for the bug gods.

but also uh, that copying behaviour is totally a cppnix bug. it wouldn't last two days in Lix HEAD if we introduced that bug because it would get noticed immediately and reverted for causing problems in using `nix shell`. i hope it's reported and fixed soon.
