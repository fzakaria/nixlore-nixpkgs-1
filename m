From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-builder: support `x86_64-linux` on `aarch64`
Date: Tue, 24 Oct 2023 11:36:03 +0000
Message-ID: <262021.rc1370016897@nixpkgs.nixlore.dev>
In-Reply-To: <262021.rc1368692144@nixpkgs.nixlore.dev>
References: <262021@nixpkgs.nixlore.dev> <262021.rc1368692144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262021#discussion_r1370016897
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -233,15 +233,25 @@ impure-cmds // appleSourcePackages // chooseLibs // {
> [...]
> -        system = toGuest stdenv.hostPlatform.system;
> +        system = null;
>        };
>  
>      in
>        nixos.config.system.build.macos-builder-installer) { modules = [ ]; };
>  
> +  linux-builder-intel = self.linux-builder.override {

Fixed 👍
