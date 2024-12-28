From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudXXPackages.apps.recognize: use lib.{getExe,getDev}, fix typo
Date: Sat, 28 Dec 2024 19:10:18 +0000
Message-ID: <366247.rc1898974572@nixpkgs.nixlore.dev>
In-Reply-To: <366247.rc1893019138@nixpkgs.nixlore.dev>
References: <366247@nixpkgs.nixlore.dev> <366247.rc1893019138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366247#discussion_r1898974572
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
> @@ -80,25 +82,25 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
>    nativeBuildInputs = lib.optionals useLibTensorflow [
>      nodejs
> -    nodejs.pkgs.node-pre-gyp
> -    nodejs.pkgs.node-gyp
> +    node-pre-gyp
> +    node-gyp

Yes, I managed to reproduce the earlier problem by setting `nixpkgs.config.allowAliases = false;`, and your edits indeed fix this
