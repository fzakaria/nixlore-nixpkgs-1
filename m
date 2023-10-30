From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geist-font: init at 1.1.0
Date: Mon, 30 Oct 2023 09:31:31 +0000
Message-ID: <264285.rc1375915681@nixpkgs.nixlore.dev>
In-Reply-To: <264285.patch.e5d8ef3fa6a2@nixpkgs.nixlore.dev>
References: <264285@nixpkgs.nixlore.dev> <264285.patch.e5d8ef3fa6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264285#discussion_r1375915681
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geist-font/package.nix b/pkgs/by-name/ge/geist-font/package.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {

This doesn't seem like it needs a C compiler

```suggestion
, stdenvNoCC
, fetchFromGitHub
}:

stdenvNoCC.mkDerivation rec {
```
