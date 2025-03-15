From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discord: add option to enable autoscrolling
Date: Sat, 15 Mar 2025 19:01:05 +0000
Message-ID: <390166.rc1997230846@nixpkgs.nixlore.dev>
In-Reply-To: <390166.patch.25a2a3b93626@nixpkgs.nixlore.dev>
References: <390166@nixpkgs.nixlore.dev> <390166.patch.25a2a3b93626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390166#discussion_r1997230846
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -211,7 +209,9 @@ stdenv.mkDerivation rec {
>  
>    desktopItem = makeDesktopItem {
>      name = pname;
> -    exec = binaryName;
> +    exec =

I don't think it should be done in here.

I may be wrong but if you really want to do something similar, you should wrap the binary using `makeBinaryWrapper` and add the option in there.
