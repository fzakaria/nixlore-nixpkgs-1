From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: drop mailerUseSendmail option and use PROTOCOL as an indication instead
Date: Thu, 26 Jun 2025 16:07:05 +0000
Message-ID: <384582.rc2169414944@nixpkgs.nixlore.dev>
In-Reply-To: <384582.patch.0886377f64fb@nixpkgs.nixlore.dev>
References: <384582@nixpkgs.nixlore.dev> <384582.patch.0886377f64fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384582#discussion_r2169414944
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -664,13 +658,12 @@ in
>          ]);
>  
>          mailer = mkMerge [
> +          {
> +            SENDMAIL_PATH = lib.mkDefault "/run/wrappers/bin/sendmail";

Will this setting cause a conflict if an external mail server is used? Can use `mkIf useSendmail`?
