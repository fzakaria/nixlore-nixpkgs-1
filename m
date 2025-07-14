From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 20:36:15 +0000
Message-ID: <424954.rc2205761949@nixpkgs.nixlore.dev>
In-Reply-To: <424954.rc2205393882@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.rc2205393882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205761949
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -214,97 +222,114 @@ in
> [...]
> -      '';
> -      serviceConfig = {
> -        Type = "oneshot";
> +    (lib.mkIf cfg.enable {
> +      users.users = lib.optionalAttrs (cfg.user == "postsrsd") {
> +        postsrsd = {
> +          group = cfg.group;
> +          uid = config.ids.uids.postsrsd;

Please disregard as per https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205759395
