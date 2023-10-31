From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-2-tod1-elan: init at 0.0.8
Date: Tue, 31 Oct 2023 23:55:17 +0000
Message-ID: <264410.rc1378267251@nixpkgs.nixlore.dev>
In-Reply-To: <264410.patch.f8e7a64bfb8b@nixpkgs.nixlore.dev>
References: <264410@nixpkgs.nixlore.dev> <264410.patch.f8e7a64bfb8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264410#discussion_r1378267251
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix b/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, lib, fetchzip, fetchgit, libfprint-tod, openssl, unzip }:
> +
> +stdenv.mkDerivation {

This doesn't seem like it needs a C compiler toolchain, so let's use `stdenvNoCC` instead!

Also, this is optional, but it makes it a lot easier for reviewers to read the diff if inputs are added/removed, when the inputs list is layed out with newlines.

I removed `fetchgit` as it seemed to be unused?

```suggestion
{ stdenvNoCC
, lib
, fetchzip
, libfprint-tod
, openssl
, unzip
}:

stdenvNoCC.mkDerivation {
```
