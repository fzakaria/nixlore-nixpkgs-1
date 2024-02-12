From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/colord: use StateDirectory for state, not home
Date: Mon, 12 Feb 2024 00:27:35 +0000
Message-ID: <288142.rc1485698389@nixpkgs.nixlore.dev>
In-Reply-To: <288142.rc1485678692@nixpkgs.nixlore.dev>
References: <288142@nixpkgs.nixlore.dev> <288142.rc1485678692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288142#discussion_r1485698389
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/colord.nix b/nixos/modules/services/x11/colord.nix
> @@ -26,11 +26,16 @@ in {
>  
>      systemd.packages = [ pkgs.colord ];
>  
> +    systemd.services.colord = {
> +      serviceConfig = {
> +        StateDirectory = "colord";

Oh, and there are some other fixes https://github.com/hughsie/colord/commit/9283abd9c00468edb94d2a06d6fa3681cae2700d
