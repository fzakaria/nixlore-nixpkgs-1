From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Thu, 16 May 2024 20:49:46 +0000
Message-ID: <310343.rc1604011494@nixpkgs.nixlore.dev>
In-Reply-To: <310343.patch.a44a2981efcd@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.patch.a44a2981efcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1604011494
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
> @@ -0,0 +1,78 @@
> +{ lib
> +, stdenv
> +, unzip
> +, jdk
> +, gradle
> +, ghidra

another instance of broken recursion structure, i think, actually 🙃

the stuff should probably be re-callPackage'd inside the passthru of ghidra, (or `.override`'d) maybe? I am not super confident that this is the ideal fix, but this will also possibly confuse someone in the future.

or we can not expose it through `passthru`, which would make people expect that it would not be affected by `overrideAttrs`. just, as long as we expose it through `ghidra`, i think that people will expect `overrideAttrs` to work.
