From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 14:24:04 +0000
Message-ID: <379731.rc2121309879@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2120880987@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2120880987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121309879
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,49 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    warnings = lib.optionals (cfg.enable && config.programs.ssh.startAgent) [
> +      ''
> +        You have enabled both `programs.ssh.startAgent` and `services.gnome.gcr-ssh-agent.enable`.

This is actually fascinating. I had no idea that they simply evaluated to their string representation by default. The `opts` pattern is also something I will start implementing in my own modules where fitting, thanks a lot for this!
