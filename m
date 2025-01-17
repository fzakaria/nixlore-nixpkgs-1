From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: add missing manual pages
Date: Fri, 17 Jan 2025 13:46:20 +0000
Message-ID: <363103.rc1920215866@nixpkgs.nixlore.dev>
In-Reply-To: <363103.patch.05c70db18a25@nixpkgs.nixlore.dev>
References: <363103@nixpkgs.nixlore.dev> <363103.patch.05c70db18a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363103#discussion_r1920215866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -348,6 +348,7 @@ in
>      # The actual implementation for this lives in man-db.nix or mandoc.nix,
>      # depending on which backend is active.
>      (mkIf cfg.man.enable {
> +      environment.systemPackages = [ pkgs.man-pages ];
>        environment.pathsToLink = [ "/share/man" ];
>        environment.extraOutputsToInstall = [ "man" ] ++ optional cfg.dev.enable "devman";

```suggestion
      environment = {
        extraOutputsToInstall = [ "man" ] ++ optional cfg.dev.enable "devman";
      	pathsToLink = [ "/share/man" ];
      	systemPackages = [ pkgs.man-pages ];
      };
```
