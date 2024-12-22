From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudXXPackages.apps.recognize: use lib.{getExe,getDev}, fix typo
Date: Sun, 22 Dec 2024 19:46:40 +0000
Message-ID: <366247.rc1895037515@nixpkgs.nixlore.dev>
In-Reply-To: <366247.patch.4bdb74811ea2@nixpkgs.nixlore.dev>
References: <366247@nixpkgs.nixlore.dev> <366247.patch.4bdb74811ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366247#discussion_r1895037515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
> @@ -80,19 +80,19 @@ stdenv.mkDerivation rec {
> [...]
>      # Skip trying to install it... (less warnings in the log)
>      sed  -i '/public function run/areturn ; //skip' recognize/lib/Migration/InstallDeps.php
>  
> -    ln -s ${ffmpeg}/bin/ffmpeg recognize/node_modules/ffmpeg-static/ffmpeg
> +    ln -s ${lib.getExe ffmpeg} recognize/node_modules/ffmpeg-static/ffmpeg
>    '';
>  
>    nativeBuildInputs = lib.optionals useLibTensorflow [

Can you also fix the aliases below?
