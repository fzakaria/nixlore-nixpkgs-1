From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Fri, 22 Dec 2023 16:20:31 +0000
Message-ID: <271071.rc1435197289@nixpkgs.nixlore.dev>
In-Reply-To: <271071.patch.340d601e84ba@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.patch.340d601e84ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1435197289
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -56,12 +53,12 @@ rec {
> [...]
>  
> -  wrapType2 = args@{ name ? "${args.pname}-${args.version}", src, extraPkgs ? pkgs: [ ], ... }: wrapAppImage
> +  wrapType2 = args@{ src, extraPkgs ? pkgs: [ ], ... }: wrapAppImage
>      (args // {
> -      inherit name extraPkgs;
> -      src = extract { inherit name src; };
> +      inherit extraPkgs;
> +      src = extract (lib.filterAttrs (key: value: builtins.elem key ["name" "pname" "version" "src"]) args);

```suggestion
      src = extract (lib.filterAttrs (key: value: builtins.elem key [ "name" "pname" "version" "src" ]) args);
```
