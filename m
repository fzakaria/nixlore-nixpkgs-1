From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lldap: bootstrap `jwt_secret` if not provided, lldap: remove emilylange from maintainers
Date: Sat, 09 Mar 2024 19:10:38 +0000
Message-ID: <294540.rc1518646370@nixpkgs.nixlore.dev>
In-Reply-To: <294540.rc1518634568@nixpkgs.nixlore.dev>
References: <294540@nixpkgs.nixlore.dev> <294540.rc1518634568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294540#discussion_r1518646370
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -107,8 +107,17 @@ in
>        wants = [ "network-online.target" ];
>        after = [ "network-online.target" ];
>        wantedBy = [ "multi-user.target" ];
> +      script = lib.optionalString (!cfg.settings ? jwt_secret) ''
> +        if [[ -z "$LLDAP_JWT_SECRET_FILE" ]] && [[ -z "$LLDAP_JWT_SECRET" ]]; then

Yes, good idea.
Pushed a comment a few moments ago :)
