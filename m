From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added candy-icons icon package
Date: Sun, 29 Oct 2023 18:24:20 +0000
Message-ID: <264047.rc1375490624@nixpkgs.nixlore.dev>
In-Reply-To: <264047.r1703017328@nixpkgs.nixlore.dev>
References: <264047@nixpkgs.nixlore.dev> <264047.r1703017328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264047#discussion_r1375490624
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/candy-icons/default.nix b/pkgs/data/icons/candy-icons/default.nix
> @@ -0,0 +1,26 @@
> +{ pkgs }:
> +
> +pkgs.stdenv.mkDerivation {

`pkgs` in the arguments makes this a lot harder to override, and I believe it might have other downsides as well. Let's expand this argument list.

Also, there doesn't seem to be any need for a C compiler toolchain, so we can use `stdenvNoCC`.

See my comment regarding `fetchzip`

```suggestion
{ stdenvNoCC
, fetchzip
, gtk3
}:

stdenvNoCC.mkDerivation {
```
