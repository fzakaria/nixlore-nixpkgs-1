From: "mdonoughe" <mdonoughe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Wed, 06 Aug 2025 01:04:33 +0000
Message-ID: <345652.rc2255628686@nixpkgs.nixlore.dev>
In-Reply-To: <345652.patch.fd8063113788@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev> <345652.patch.fd8063113788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#discussion_r2255628686
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/omada.nix b/nixos/modules/services/networking/omada.nix
> @@ -0,0 +1,109 @@
> [...]
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      allowedUDPPorts = [
> +        19810 # discovery port
> +        29810 # discovery port
> +      ];
> +      allowedTCPPorts = [
> +        8043 # web port
> +        8088 # web port

If somebody is using a reverse proxy, they will want to expose all the ports except for these two. They should probably be behind a separate option.
