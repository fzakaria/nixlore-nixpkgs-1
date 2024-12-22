From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudXXPackages.apps.recognize: use lib.{getExe,getDev}, fix typo
Date: Sun, 22 Dec 2024 16:07:58 +0000
Message-ID: <366247.rc1894981466@nixpkgs.nixlore.dev>
In-Reply-To: <366247.rc1893019138@nixpkgs.nixlore.dev>
References: <366247@nixpkgs.nixlore.dev> <366247.rc1893019138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366247#discussion_r1894981466
X-GitHub-Login: Ma27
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

So apparently this is a deprecated alias which makes evaluation fail with `allowAliases = false;` which our CI does. I have yet to check why this wasn't caught, but this is still an issue. Please change accordingly or convince the nodejs people to un-alias it.
