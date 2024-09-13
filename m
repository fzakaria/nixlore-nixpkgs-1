From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tailscale: 1.72.1 -> 1.74.0
Date: Fri, 13 Sep 2024 06:20:33 +0000
Message-ID: <341474.rc1758247130@nixpkgs.nixlore.dev>
In-Reply-To: <341474.patch.40a20e6af106@nixpkgs.nixlore.dev>
References: <341474@nixpkgs.nixlore.dev> <341474.patch.40a20e6af106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341474#discussion_r1758247130
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25777,7 +25777,9 @@ with pkgs;
>  
>    systemd-journal2gelf = callPackage ../tools/system/systemd-journal2gelf { };
>  
> -  tailscale = callPackage ../servers/tailscale { };
> +  tailscale = callPackage ../servers/tailscale {
> +    buildGoModule = buildGo123Module;
> +  };

It seems we may also need to override it for:
- `tailscale-gitops-pusher`
- `tailscale-nginx-auth`
