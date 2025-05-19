From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conky: 1.19.6 -> 1.22.1, fix cross and docs, and modernize
Date: Mon, 19 May 2025 17:06:46 +0000
Message-ID: <400497.rc2096163803@nixpkgs.nixlore.dev>
In-Reply-To: <400497.rc2096100095@nixpkgs.nixlore.dev>
References: <400497@nixpkgs.nixlore.dev> <400497.rc2096100095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400497#discussion_r2096163803
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
> @@ -166,46 +159,49 @@ stdenv.mkDerivation rec {
> [...]
> -
> -  doCheck = true;
> -
> -  meta = with lib; {
> +  cmakeFlags = [
> +    (lib.cmakeBool "REPRODUCIBLE_BUILD" true)
> +    (lib.cmakeBool "RELEASE" true)
> +    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)

oh, i guess you do still have to set `doCheck = true` since [the default](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L291) is false :(
