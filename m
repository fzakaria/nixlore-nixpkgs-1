From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onedriver: doesn't work on KDE plasma - TLS/SSL support not available; install glib-networking
Date: Sat, 11 May 2024 16:42:46 +0000
Message-ID: <308666.c2105950769@nixpkgs.nixlore.dev>
In-Reply-To: <308666@nixpkgs.nixlore.dev>
References: <308666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308666#issuecomment-2105950769
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying to use the code from [your commit](https://github.com/NixOS/nixpkgs/blob/4c97436473b756ee6d02e58e43de673d367c73fb/pkgs/by-name/on/onedriver/package.nix) in my own config with callPackage gives me
> 
> ```nix
>        error: evaluation aborted with the following error message: 'Function called without required argument "wrapGAppsHook3" at /nix/store/yp43zx2bvb3f7qkfy97z4bmri7i1irdx-source/pkgs/onedriver-his.nix:9, did you mean "wrapGAppsHook" or "wrapGAppsHook4"?'
> ```
> 
> if I use `wrapGAppsHook4` instead of `wrapGAppsHook3` it works perfectly

That is because `wrapGAppsHook3` is only on `nixos-unstable` right now, if you're using `nixos-23.11` you need to use `wrapGAppsHook`, which is the same thing :)

Glad to know the problem has been fixed for you. As for the blank page, it seems to be an upstream issue with onedriver and Plasma 6 (see jstaf/onedriver#398), but since I don't use Plasma I'm afraid I cannot help..
