From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] construct: init at 0.1.0
Date: Fri, 16 Feb 2024 03:15:44 +0000
Message-ID: <289114.rc1491912547@nixpkgs.nixlore.dev>
In-Reply-To: <289114.patch.891957097744@nixpkgs.nixlore.dev>
References: <289114@nixpkgs.nixlore.dev> <289114.patch.891957097744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289114#discussion_r1491912547
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/construct/package.nix b/pkgs/by-name/co/construct/package.nix
> @@ -0,0 +1,37 @@
> +{ llvmPackages
> +, stdenv
> +, lib
> +, fetchFromGitHub
> +, boost
> +}:
> +
> +stdenv.mkDerivation rec {

From what I've picked up `finalAttrs` is preferred over `rec`, maybe someone more familiar with the details could chime in and provide some background information in this?

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
