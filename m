From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3b: remove, refer users to k3b 24.08 (Qt 6)
Date: Sun, 10 Nov 2024 14:52:20 +0000
Message-ID: <351093.rc1835714293@nixpkgs.nixlore.dev>
In-Reply-To: <351093.patch.8a34d575f660@nixpkgs.nixlore.dev>
References: <351093@nixpkgs.nixlore.dev> <351093.patch.8a34d575f660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351093#discussion_r1835714293
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/k3b.nix b/nixos/modules/programs/k3b.nix
> @@ -23,7 +23,7 @@
>    config = lib.mkIf config.programs.k3b.enable {
>  
>      environment.systemPackages = with pkgs; [
> -      k3b
> +      kdePackages.k3b
>        dvdplusrwtools

I think the entire module is actually unnecessary now. We add all the things to the wrapper [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/gear/k3b/default.nix#L46-L57), and then k3b elevates via kauth [here](https://invent.kde.org/multimedia/k3b/-/blob/master/src/helper/k3bhelper.cpp?ref_type=heads).
