From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clash-verge: enable serviceModule by default
Date: Mon, 23 Dec 2024 13:34:33 +0000
Message-ID: <363005.rc1895760370@nixpkgs.nixlore.dev>
In-Reply-To: <363005.rc1895191469@nixpkgs.nixlore.dev>
References: <363005@nixpkgs.nixlore.dev> <363005.rc1895191469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363005#discussion_r1895760370
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -37,13 +42,19 @@
> [...]
>  
> -      security.wrappers.clash-verge = lib.mkIf cfg.tunMode {
> -        owner = "root";
> -        group = "root";
> -        capabilities = "cap_net_bind_service,cap_net_admin=+ep";
> -        source = "${lib.getExe cfg.package}";
> +      systemd.services.clash-verge = {
> +        enable = true;

Why noy?
