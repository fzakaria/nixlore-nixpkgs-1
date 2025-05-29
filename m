From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-kms: refactor
Date: Thu, 29 May 2025 18:08:56 +0000
Message-ID: <409933.rc2114492127@nixpkgs.nixlore.dev>
In-Reply-To: <409933.rc2114444697@nixpkgs.nixlore.dev>
References: <409933@nixpkgs.nixlore.dev> <409933.rc2114444697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409933#discussion_r2114492127
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-kms/default.nix b/pkgs/development/python-modules/google-cloud-kms/default.nix
> @@ -53,11 +54,18 @@ buildPythonPackage rec {
> [...]
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "google-cloud-kms-v[0-9.]+)"
> +    ];
> +  };

`gitUpdater` will grab the wrong update from monorepos with multiple components in the release list. The updater gets a list of tags, [strips off the prefix](https://github.com/NixOS/nixpkgs/blob/9709fef3cbb84d85bef4ce1c7a47fb5a26dc452b/pkgs/common-updater/generic-updater.nix#L89-L93) then sorts and grabs the first. It's not filtering by prefix.  

Having been bitten by this multiple times (e.g. on langchain and langgraph), I've found the only reliable fix is the one I'm using. `nix-update-script` is applying the regex as a filter before sorting.
