From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext, texinfo: Remove spurious xz
Date: Sun, 26 May 2024 17:27:37 +0000
Message-ID: <314670.rc1615276315@nixpkgs.nixlore.dev>
In-Reply-To: <314670.rc1615162411@nixpkgs.nixlore.dev>
References: <314670@nixpkgs.nixlore.dev> <314670.rc1615162411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314670#discussion_r1615276315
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

strictDeps is already set and --with-xz seems to be not properly checked and I think right now it is inneffective. We would probably need to move xz to buildInputs to properly work but it doesn't seem to do anything, at least nothing is linked against it.

```suggestion
```
