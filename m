From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdicom: init at 1.0.5
Date: Tue, 24 Oct 2023 20:37:07 +0000
Message-ID: <263214.rc1370784528@nixpkgs.nixlore.dev>
In-Reply-To: <263214.patch.dd3f20b67e29@nixpkgs.nixlore.dev>
References: <263214@nixpkgs.nixlore.dev> <263214.patch.dd3f20b67e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263214#discussion_r1370784528
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdicom/default.nix b/pkgs/development/libraries/libdicom/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub, uthash, meson, ninja, cmake, check, pkg-config }:
> +
> +stdenv.mkDerivation rec {

I think it would be useful to use the `finalAttrs` pattern here
* History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293/12
* Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes

(also see other places in nixpkgs, more and more packages adopt it)
