From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Sun, 18 Feb 2024 21:51:00 +0000
Message-ID: <288857.rc1493854009@nixpkgs.nixlore.dev>
In-Reply-To: <288857.patch.1e239b3ae211@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.patch.1e239b3ae211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1493854009
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -302,13 +397,13 @@ let
> [...]
> -    else if stdenv.system == "x86_64-darwin" then
> +    else if effectiveStdenv.system == "x86_64-darwin" then
>        "macosx_10_9_${arch}"
> -    else if stdenv.system == "aarch64-darwin" then
> +    else if effectiveStdenv.system == "aarch64-darwin" then
>        "macosx_11_0_${arch}"
> -    else throw "Unsupported target platform: ${stdenv.hostPlatform}";
> +    else throw "Unsupported target platform: ${effectiveStdenv.hostPlatform}";

(TODO for myself: look into and maybe open a separate issue)

Out of scope, but I didn't notice this before and it looks suspicious that a downstream derivation is computing the python "platform tags", and the more so that it uses `throw`. I wonder the nixpkgs python machinery is already implementing this logic elsewhere
