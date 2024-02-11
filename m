From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/colord: use StateDirectory for state, not home
Date: Sun, 11 Feb 2024 22:35:53 +0000
Message-ID: <288142.rc1485678692@nixpkgs.nixlore.dev>
In-Reply-To: <288142.patch.82684efbb2a3@nixpkgs.nixlore.dev>
References: <288142@nixpkgs.nixlore.dev> <288142.patch.82684efbb2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288142#discussion_r1485678692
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

The directory is already created by `tmpfiles.d`. Maybe we can just remove the home?
