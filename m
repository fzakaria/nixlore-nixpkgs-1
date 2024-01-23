From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umockdev: enable strictDeps
Date: Tue, 23 Jan 2024 16:33:46 +0000
Message-ID: <283252.rc1463576623@nixpkgs.nixlore.dev>
In-Reply-To: <283252.rc1463512432@nixpkgs.nixlore.dev>
References: <283252@nixpkgs.nixlore.dev> <283252.rc1463512432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283252#discussion_r1463576623
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/umockdev/default.nix b/pkgs/development/libraries/umockdev/default.nix
> @@ -59,10 +59,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeCheckInputs = [
>      python3
> -    which
> +    systemdMinimal

We either require everything using umockdev to provide a udevadm binary in the environment umockdev runs in, or we patch in some path to it.

Considering it's only used for testcases, either way is probably fine?
