From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: relax hardening when using sendmail
Date: Mon, 24 Feb 2025 01:53:50 +0000
Message-ID: <384580.rc1966975699@nixpkgs.nixlore.dev>
In-Reply-To: <384580.patch.232e7b6df081@nixpkgs.nixlore.dev>
References: <384580@nixpkgs.nixlore.dev> <384580.patch.232e7b6df081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384580#discussion_r1966975699
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -65,6 +65,8 @@ let
>  
>    vaultwarden = cfg.package.override { inherit (cfg) dbBackend; };
>  
> +  useSendmail =
> +    (configEnv ? SENDMAIL_COMMAND) && (configEnv ? USE_SENDMAIL) && (configEnv.USE_SENDMAIL == "true");

`SENDMAIL_COMMAND` doesn't need to be specified if you add it to `systemd.services.vaultwarden.path`.
```suggestion
  useSendmail = configEnv.USE_SENDMAIL or null == "true";
```
