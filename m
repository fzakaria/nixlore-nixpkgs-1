From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluesnooze: init at 1.2
Date: Mon, 28 Apr 2025 23:56:14 +0000
Message-ID: <402594.rc2065061740@nixpkgs.nixlore.dev>
In-Reply-To: <402594.patch.52d385c37a67@nixpkgs.nixlore.dev>
References: <402594@nixpkgs.nixlore.dev> <402594.patch.52d385c37a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402594#discussion_r2065061740
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluesnooze/package.nix b/pkgs/by-name/bl/bluesnooze/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  fetchurl,
> +  lib,
> +  stdenv,
> +  unzip,
> +}:
> +stdenv.mkDerivation rec {

Let's use `finalAttrs` to improve override flexibility:
- #315337
