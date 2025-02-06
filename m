From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Thu, 06 Feb 2025 22:52:39 +0000
Message-ID: <379731.rc1945584947@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc1945212609@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc1945212609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r1945584947
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,32 @@
> [...]
> +    services.gnome.gcr-ssh-agent = {
> +      enable = lib.mkEnableOption "GCR ssh-agent";
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.packages = [ pkgs.gcr_4 ];
> +    systemd.user.sockets.gcr-ssh-agent.wantedBy = [ "sockets.target" ];

> It cannot start after boot since it is a user service.

This code is setting the socket to be enabled for the user manager by default, it has nothing to do with boot

> It cannot rely on socket activation because by the time something could do it, we would already need to have a session the something could run in, and then it would be too late for the environment to be updated.

It relies on socket activation just fine. If you only enable the service and not the socket, then you don't get environment updating _at all_ since that is only done as an `ExecStartPost` on the .socket unit (though I have seen noise upstream about stopping setting it from systemd units by default and use some other mechanism)
