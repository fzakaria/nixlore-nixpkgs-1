From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rust-analyzer-unwrapped: 2024-09-02 -> 2024-11-11
Date: Sat, 16 Nov 2024 20:40:20 +0000
Message-ID: <354304.rc1845235661@nixpkgs.nixlore.dev>
In-Reply-To: <354304.patch.2fa0afb7fd6b@nixpkgs.nixlore.dev>
References: <354304@nixpkgs.nixlore.dev> <354304.patch.2fa0afb7fd6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354304#discussion_r1845235661
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -1,30 +1,41 @@
> [...]
> -, nix-update-script
> +{
> +  lib,
> +  stdenv,
> +  callPackage,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  CoreServices,

I believe this can be replaced by the new `darwin.apple_sdk_*` since #346043 (TL;DR: #354146). But I don't have a darwin machine. You can leave it as is if you cannot test it.

If this can be removed, we can also migrate `rust-analyzer*` to `pkgs/by-name`.
