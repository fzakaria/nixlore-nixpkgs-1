From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptolyzer: clean up & add ngi team
Date: Wed, 09 Jul 2025 11:19:00 +0000
Message-ID: <423098.rc2194757087@nixpkgs.nixlore.dev>
In-Reply-To: <423098.patch.711128415680@nixpkgs.nixlore.dev>
References: <423098@nixpkgs.nixlore.dev> <423098.patch.711128415680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423098#discussion_r2194757087
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
> @@ -56,11 +57,14 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "cryptolyzer" ];
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };

An explicit update script shouldn't be needed now that https://github.com/ngi-nix/ngipkgs/issues/1326 is resolved.
