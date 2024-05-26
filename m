From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext, texinfo: Remove spurious xz
Date: Sun, 26 May 2024 17:43:16 +0000
Message-ID: <314670.rc1615284649@nixpkgs.nixlore.dev>
In-Reply-To: <314670.patch.e0cbd6c7c7ca@nixpkgs.nixlore.dev>
References: <314670@nixpkgs.nixlore.dev> <314670.patch.e0cbd6c7c7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314670#discussion_r1615284649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
>    strictDeps = true;
>    nativeBuildInputs = [
>      xz
> -    xz.bin
> +    (lib.getBin xz)

```suggestion
```
I've run diffoscope on a gettext build with and without xz and booth are equal. I think we can just drop xz entirely from here.

and we can also drop the ``"--with-xz"`` arg in line 31.
