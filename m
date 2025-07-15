From: "wulpine" <wulpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cashews: 7.4.0 -> 7.4.1
Date: Tue, 15 Jul 2025 14:02:04 +0000
Message-ID: <425398.rc2207588745@nixpkgs.nixlore.dev>
In-Reply-To: <425398.patch.aea493fed3f4@nixpkgs.nixlore.dev>
References: <425398@nixpkgs.nixlore.dev> <425398.patch.aea493fed3f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425398#discussion_r2207588745
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cashews/default.nix b/pkgs/development/python-modules/cashews/default.nix
> @@ -60,10 +61,12 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "cashews" ];
>  
> +  passthru.updateScript = nix-update-script { };
> +

`buildPythonPackage` already includes an update script [by default](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L404-L411) so adding `nix-update-script` seems unnecessary to me.
