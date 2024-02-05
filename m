From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inotify-info: init at unstable-2024-01-05
Date: Mon, 05 Feb 2024 21:57:12 +0000
Message-ID: <286538.rc1478952089@nixpkgs.nixlore.dev>
In-Reply-To: <286538.patch.248d90e6ec20@nixpkgs.nixlore.dev>
References: <286538@nixpkgs.nixlore.dev> <286538.patch.248d90e6ec20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286538#discussion_r1478952089
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inotify-info/package.nix b/pkgs/by-name/in/inotify-info/package.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

I think the `finalAttrs` pattern should be used here, it allows for more effective overriding.

More info here: https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
