From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: Link Puppeteer to Chromium
Date: Mon, 15 Jan 2024 08:37:39 +0000
Message-ID: <272592.rc1452063557@nixpkgs.nixlore.dev>
In-Reply-To: <272592.patch.44896b15cb8c@nixpkgs.nixlore.dev>
References: <272592@nixpkgs.nixlore.dev> <272592.patch.44896b15cb8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272592#discussion_r1452063557
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-azure-login/package.nix b/pkgs/by-name/aw/aws-azure-login/package.nix
> @@ -60,17 +62,40 @@ stdenv.mkDerivation rec {
> [...]
> -      --add-flags "$out/lib/node_modules/aws-azure-login/lib/index.js"
> +      --add-flags "$out/lib/node_modules/aws-azure-login/lib/index.js" \
> +      --set PUPPETEER_EXECUTABLE_PATH "${lib.getExe chromium}"
>  
>      runHook postInstall
>    '';
>  
> +  passthru.tests.aws-azure-login =

I suggest moving test code to separate `test.nix` file (see: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gdal/default.nix and https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gdal/tests.nix as example)
