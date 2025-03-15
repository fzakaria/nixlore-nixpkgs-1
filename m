From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Sat, 15 Mar 2025 15:45:23 +0000
Message-ID: <388939.rc1996980821@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r1996980821
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,926 @@
> [...]
> +      }
> +      {
> +        assertion = cfg.config.smtp_server.tls_private_key_path != null;
> +        message = "`services.postal.config.smtp_server.tls_private_key_path` must be set when TLS is enabled.";
> +      }
> +    ];
> +
> +    systemd.tmpfiles.rules = [

Maybe checkout `systemd.tmpfiles.settings` for an attribute based interface for tmpfiles ^^
