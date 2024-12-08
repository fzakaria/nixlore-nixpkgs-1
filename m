From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wakapi: don't merge EnvironmentFile paths
Date: Sun, 08 Dec 2024 15:35:38 +0000
Message-ID: <363205.rc1874927187@nixpkgs.nixlore.dev>
In-Reply-To: <363205.rc1874926219@nixpkgs.nixlore.dev>
References: <363205@nixpkgs.nixlore.dev> <363205.rc1874926219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363205#discussion_r1874927187
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wakapi.nix b/nixos/modules/services/web-apps/wakapi.nix
> @@ -142,9 +142,10 @@ in
>            (mkIf (cfg.passwordSalt != null) "WAKAPI_PASSWORD_SALT=${cfg.passwordSalt}")
>            (mkIf (cfg.smtpPassword != null) "WAKAPI_MAIL_SMTP_PASS=${cfg.smtpPassword}")
>          ];
> +
>          EnvironmentFile = [
> -          (optional (cfg.passwordSaltFile != null) cfg.passwordSaltFile)
> -          (optional (cfg.smtpPasswordFile != null) cfg.smtpPasswordFile)
> +          (lib.optionalString (cfg.passwordSaltFile != null) cfg.passwordSaltFile)

Instead:
```
EnvironmentFile = (lib.optional (cfg.passwordSaltFile != null) cfg.passwordSaltFile) ++ (lib.optional (cfg.smtpPasswordFile != null) cfg.smtpPasswordFile)
```
