From: "user12349872398470129740892375" <user12349872398470129740892375@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-sh: add runtime secret file support
Date: Fri, 22 Nov 2024 20:10:35 +0000
Message-ID: <358060.rc1854593680@nixpkgs.nixlore.dev>
In-Reply-To: <358060.rc1853416377@nixpkgs.nixlore.dev>
References: <358060@nixpkgs.nixlore.dev> <358060.rc1853416377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358060#discussion_r1854593680
X-GitHub-Login: user12349872398470129740892375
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

Fixed!
