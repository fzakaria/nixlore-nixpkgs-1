From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openrgb: fix issue for G502
Date: Wed, 26 Mar 2025 04:31:31 +0000
Message-ID: <384212.rc2013372146@nixpkgs.nixlore.dev>
In-Reply-To: <384212.patch.b3cc75afb658@nixpkgs.nixlore.dev>
References: <384212@nixpkgs.nixlore.dev> <384212.patch.b3cc75afb658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384212#discussion_r2013372146
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/openrgb.nix b/nixos/modules/services/hardware/openrgb.nix
> @@ -54,6 +54,8 @@ in
>  
>      systemd.services.openrgb = {
>        description = "OpenRGB server daemon";
> +      after = [ "network.target" ];
> +      wants = [ "dev-usb.device" ];

`wants` declares a weak dependency, in that case, it's okay with me. Most RGB devices are USB or from Motherboard header.
