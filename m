From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Tue, 19 Nov 2024 16:44:21 +0000
Message-ID: <333546.rc1848707764@nixpkgs.nixlore.dev>
In-Reply-To: <333546.patch.230998b48fcd@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev> <333546.patch.230998b48fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#discussion_r1848707764
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -1,29 +1,44 @@
> [...]
>    nix-update-script,
> +  apple-sdk,
> +  swift,
> +  xcbuildHook,
>  }:
>  
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: {

You need to use `swiftPackages.stdenv` when using Swift; the build on `x86_64-darwin` is broken right now.
