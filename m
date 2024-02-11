From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/colord: use StateDirectory for state, not home
Date: Sun, 11 Feb 2024 23:19:25 +0000
Message-ID: <288142.rc1485686472@nixpkgs.nixlore.dev>
In-Reply-To: <288142.rc1485678692@nixpkgs.nixlore.dev>
References: <288142@nixpkgs.nixlore.dev> <288142.rc1485678692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288142#discussion_r1485686472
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

I think that would make sense for `ProtectHome` to block access to the declared home directory. But if this does not work without it then it cannot work anywhere else either.
