From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.insightface: disable tests on aarch64
Date: Tue, 29 Oct 2024 09:32:42 +0000
Message-ID: <351917.rc1820434544@nixpkgs.nixlore.dev>
In-Reply-To: <351917.patch.f3048326c03b@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev> <351917.patch.f3048326c03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917#discussion_r1820434544
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
> @@ -58,19 +58,24 @@ buildPythonPackage rec {
>      tqdm
>    ];
>  
> -  pythonImportsCheck = [
> +  # aarch64-linux tries to get cpu information from /sys, which isn't available
> +  # inside the nix build sandbox.
> +  pythonImportsCheck = lib.optionals (stdenv.buildPlatform.system != "aarch64-linux") [

We can use `dontUsePythonImportsCheck` here.
