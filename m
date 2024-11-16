From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mopidy: test & cleanup
Date: Sat, 16 Nov 2024 00:02:42 +0000
Message-ID: <356021.rc1844709983@nixpkgs.nixlore.dev>
In-Reply-To: <356021.rc1844143285@nixpkgs.nixlore.dev>
References: <356021@nixpkgs.nixlore.dev> <356021.rc1844143285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356021#discussion_r1844709983
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
> @@ -1,23 +1,19 @@
> [...]
> +  mopidyConf = pkgs.writeText "mopidy.conf" cfg.configuration;
>  
> -  mopidyEnv = buildEnv {
> -    name = "mopidy-with-extensions-${mopidy.version}";
> -    paths = closePropagation cfg.extensionPackages;
> -    pathsToLink = [ "/${mopidyPackages.python.sitePackages}" ];
> -    nativeBuildInputs = [ makeWrapper ];
> +  mopidyEnv = pkgs.buildEnv {

good catch. merged it and will rebase
