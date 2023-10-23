From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-builder: support `x86_64-linux` on `aarch64`
Date: Mon, 23 Oct 2023 13:39:35 +0000
Message-ID: <262021.rc1368692144@nixpkgs.nixlore.dev>
In-Reply-To: <262021.patch.ab1f45f3d3b1@nixpkgs.nixlore.dev>
References: <262021@nixpkgs.nixlore.dev> <262021.patch.ab1f45f3d3b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262021#discussion_r1368692144
X-GitHub-Login: roberth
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

nit:

```suggestion
  linux-builder-x86_64 = self.linux-builder.override {
```
