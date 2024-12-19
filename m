From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudXXPackages.apps.recognize: use lib.{getExe,getDev}, fix typo
Date: Thu, 19 Dec 2024 19:16:14 +0000
Message-ID: <366247.rc1893019138@nixpkgs.nixlore.dev>
In-Reply-To: <366247.patch.4bdb74811ea2@nixpkgs.nixlore.dev>
References: <366247@nixpkgs.nixlore.dev> <366247.patch.4bdb74811ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366247#discussion_r1893019138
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

I wanted the node-gyp version to correspond to the nodejs version, such that one could simply override nodejs to get the desired output result. (But I do not know this node-gyp stuff well, so if I'm mistaken, let me know)
