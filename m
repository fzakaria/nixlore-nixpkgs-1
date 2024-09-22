From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.lockfile: Remove usage of nose; modernize
Date: Sun, 22 Sep 2024 17:34:16 +0000
Message-ID: <343765.rc1770600098@nixpkgs.nixlore.dev>
In-Reply-To: <343765.patch.16460dea9802@nixpkgs.nixlore.dev>
References: <343765@nixpkgs.nixlore.dev> <343765.patch.16460dea9802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343765#discussion_r1770600098
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lockfile/default.nix b/pkgs/development/python-modules/lockfile/default.nix
> @@ -14,25 +14,28 @@ buildPythonPackage rec {
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "6aed02de03cba24efabcd600b30540140634fc06cfa603822d508d5361e9f799";
> +    hash = "sha256-au0C3gPLok76vNYAswVAFAY0/AbPpgOCLVCNU2Hp95k=";
>    };
>  
> +  # The __init__ method doesn't do anything relevant as far as I can tell
> +  # So we disable it, since it also makes pytest fail.

I think the undoing of the monkey patch in the teardown function won’t work properly without it? But it could probably be moved to the class level, like the subclasses do.
