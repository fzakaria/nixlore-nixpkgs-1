From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 14:49:20 +0000
Message-ID: <305538.rc1597652320@nixpkgs.nixlore.dev>
In-Reply-To: <305538.rc1597567989@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.rc1597567989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597652320
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,366 @@
> [...]
> +      type = nullOr str;
> +      default = null;
> +      description = "File containing the private key belonging to the global server certificate.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users.users.cyrus = optionalAttrs (cfg.user == "cyrus") {

Isn’t it a common practice in NixOS modules?
