From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 03 Jan 2024 13:16:13 +0000
Message-ID: <278454.rc1440441616@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1440441616
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,108 @@
> [...]
> +        # LDAP_QUERY_BIND=""
> +        # LDAP_QUERY_PASSWORD=""
> +        # LDAP_USER_FILTER="(&(|({id_attribute}={input})({mail_attribute}={input}))(objectClass=person))"
> +
> +        # LDAP_ADMIN_FILTER=""
> +        # LDAP_ID_ATTRIBUTE=uid
> +        # LDAP_NAME_ATTRIBUTE=name
> +        # LDAP_MAIL_ATTRIBUTE=mail

Rather than try to introduce 1001 options, I would add an `extraConfig` option similar to `paperless`.

You can them do something like:

```
services.mealie.extraConfig = {
    DB_ENGINE = lib.mkDefault "sqlite";
    API_DOCS = lib.mkDefault "False";
    TOKEN_TIME = lib.mkDefault "24";
    PRODUCTION = lib.mkDefault "true";
    # Arguably, `logLevel` isn't very useful as an option, it could just 
    LOG_LEVEL = cfg.logLevel;
};
```

BTW: different casing between `False` and `true` looks weird.
