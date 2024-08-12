From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minetest: 5.8.0 -> 5.9.0
Date: Mon, 12 Aug 2024 19:39:50 +0000
Message-ID: <334206.rc1714283099@nixpkgs.nixlore.dev>
In-Reply-To: <334206.patch.e9761ca2ae6c@nixpkgs.nixlore.dev>
References: <334206@nixpkgs.nixlore.dev> <334206.patch.e9761ca2ae6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334206#discussion_r1714283099
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
> @@ -29,37 +27,33 @@
> [...]
>  , OpenAL ? openal
>  , Carbon
>  , Cocoa
> -, withTouchSupport ? false
> +, Kernel
>  , buildClient ? true
>  , buildServer ? true
>  }:

Optionally, change all those Darwin dependencies by Darwin and use 
```nix
  let
    inherit (darwin.apple_sdk.frameworks) OpenGL OpenAL Carbon Cocoa Kernel;
  in
  . . . 
```
