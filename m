From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Sat, 13 Jul 2024 06:30:53 +0000
Message-ID: <311189.rc1676770602@nixpkgs.nixlore.dev>
In-Reply-To: <311189.rc1676286553@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev> <311189.rc1676286553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#discussion_r1676770602
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
> @@ -0,0 +1,28 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = with pkgs; [ localsend ];
> +    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall firewallPort;
> +  };
> +}

If they are willing to maintain it of course, else @Luis-Licea or @Pandapip1 should be added.
