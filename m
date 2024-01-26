From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopewars: init at 1.6.2
Date: Fri, 26 Jan 2024 07:58:30 +0000
Message-ID: <281805.rc1467323970@nixpkgs.nixlore.dev>
In-Reply-To: <281805.r1845225032@nixpkgs.nixlore.dev>
References: <281805@nixpkgs.nixlore.dev> <281805.r1845225032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281805#discussion_r1467323970
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dopewars/default.nix b/pkgs/games/dopewars/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, gtk3, autoconf, automake, ncurses, curl }:
> +
> +stdenv.mkDerivation {

You should use the `finalAttrs` pattern here so that overriding is possible.

https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
