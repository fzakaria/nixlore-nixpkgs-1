From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Fri, 30 May 2025 21:59:40 +0000
Message-ID: <379731.rc2116715770@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2116715770
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,31 @@
> [...]
> +  options = {
> +    services.gnome.gcr-ssh-agent = {
> +      enable = lib.mkEnableOption "GCR ssh-agent";
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.packages = [ pkgs.gcr_4 ];

```suggestion
    systemd.packages = [ cfg.package ];
```

If doing https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2116715574
