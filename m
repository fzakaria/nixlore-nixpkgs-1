From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Wed, 15 Nov 2023 22:53:23 +0000
Message-ID: <267461.rc1394951839@nixpkgs.nixlore.dev>
In-Reply-To: <267461@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1394951839
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, dill
> +, psutil
> +, makeWrapper
> +, python3
> +, bash
> +}:
> +
> +buildPythonPackage rec {

It might be more appropriate to use [buildPythonApplication](https://ryantm.github.io/nixpkgs/languages-frameworks/python/#buildpythonapplication-function).
If you do this you'll have to do `callPackage` instead of `python3Packages.callPackage` in `all-packages.nix`.
Look at the linked page for more info.
