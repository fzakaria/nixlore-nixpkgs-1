From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Postfix service in systemd-nspawn `-U` containers
Date: Thu, 09 Oct 2025 06:40:33 +0000
Message-ID: <424675.rc2415717906@nixpkgs.nixlore.dev>
In-Reply-To: <424675.patch.f2eda9a6a9d6@nixpkgs.nixlore.dev>
References: <424675@nixpkgs.nixlore.dev> <424675.patch.f2eda9a6a9d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424675#discussion_r2415717906
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -894,7 +894,7 @@ in
>              ${lib.concatStringsSep "\n" (
>                lib.mapAttrsToList (to: from: ''
>                  ln -sf ${from} /var/lib/postfix/conf/${to}
> -                ${pkgs.postfix}/bin/postmap /var/lib/postfix/conf/${to}
> +                ${pkgs.postfix}/bin/postmap -o -p /var/lib/postfix/conf/${to}

```suggestion
                ${pkgs.postfix}/bin/postmap -o /var/lib/postfix/conf/${to}
```

> Keep the SASL client password file in `/etc/postfix`, and make the file read+write only for `root` to protect the username/password combinations against other users.

https://www.postfix.org/SASL_README.html#client_sasl_enable
