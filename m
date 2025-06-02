From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 14:42:12 +0000
Message-ID: <379731.rc2121369331@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2121346027@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2121346027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121369331
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,52 @@
> [...]
> +        default = [ "gcr_4" ];
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = lib.singleton {
> +      assertion = cfg.enable && sshCfg.startAgent;

Good catch :)
