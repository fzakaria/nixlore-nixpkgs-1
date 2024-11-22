From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: add runtime secret file support
Date: Fri, 22 Nov 2024 07:43:59 +0000
Message-ID: <358060.rc1853416377@nixpkgs.nixlore.dev>
In-Reply-To: <358060.patch.8e9df96aee53@nixpkgs.nixlore.dev>
References: <358060@nixpkgs.nixlore.dev> <358060.patch.8e9df96aee53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358060#discussion_r1853416377
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -82,11 +123,23 @@ in
> [...]
> +        };
> +
>          serviceConfig = {
>            ExecStart = "${cfg.package}/bin/ntfy serve -c ${configuration}";
>            User = cfg.user;
>            StateDirectory = "ntfy-sh";
>  
> +          LoadCredential = lib.mkIf (cfg.smtpSenderPassFile != null || cfg.webPushPrivateKeyFile != null)

After thinking about this, I think it still works if `LoadCredential `and `environment` are just empty, right? So there should be no need for a mkIf here
