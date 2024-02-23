From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: add disable update patch
Date: Fri, 23 Feb 2024 21:41:20 +0000
Message-ID: <290805.rc1501200044@nixpkgs.nixlore.dev>
In-Reply-To: <290805.patch.d5decf6e964b@nixpkgs.nixlore.dev>
References: <290805@nixpkgs.nixlore.dev> <290805.patch.d5decf6e964b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290805#discussion_r1501200044
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -85,7 +85,13 @@ in stdenv.mkDerivation {
>    patches =
>       optional enableHardening ./hardened.patch
>       # Since VirtualBox 7.0.8, VBoxSDL requires SDL2, but the build framework uses SDL1
> -  ++ optional (!headless) ./fix-sdl.patch
> +  ++ optional (!headless) [ ./fix-sdl.patch

```suggestion
  ++ optionals (!headless) [ ./fix-sdl.patch
```

You should use `optionals` here, since you're wrapping twice the value using `optional`.
