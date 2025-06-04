From: "alkasm" <alkasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Wed, 04 Jun 2025 04:02:43 +0000
Message-ID: <413747.rc2125569639@nixpkgs.nixlore.dev>
In-Reply-To: <413747.rc2125129859@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.rc2125129859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2125569639
X-GitHub-Login: alkasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conjure-python-client/default.nix b/pkgs/development/python-modules/conjure-python-client/default.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  requests,
> +}:
> +buildPythonPackage rec {
> +  version = "2.13.0";

All generated conjure clients were pinned to `<3.0.0` because of this: https://github.com/palantir/conjure-python/issues/1027
but looks like it's been resolved! So I'll bump the version.
