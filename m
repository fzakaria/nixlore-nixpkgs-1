From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umockdev: enable strictDeps
Date: Tue, 23 Jan 2024 16:12:48 +0000
Message-ID: <283252.rc1463535591@nixpkgs.nixlore.dev>
In-Reply-To: <283252.rc1463512432@nixpkgs.nixlore.dev>
References: <283252@nixpkgs.nixlore.dev> <283252.rc1463512432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283252#discussion_r1463535591
X-GitHub-Login: hcsch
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

Ah, I completely forgot that when looking at https://github.com/NixOS/nixpkgs/issues/280697. The way it is now, `udevadm` isn't necessarily in the program's path and even if it is, it might not be from the same systemd version it has in its inputs. Patching that is kinda the only clean way, right? _Edit: That or wrapping the program with `PATH` set accordingly_
