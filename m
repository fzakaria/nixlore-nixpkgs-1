From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Postfix service in systemd-nspawn `-U` containers
Date: Mon, 27 Oct 2025 02:09:05 +0000
Message-ID: <424675.rc2464269507@nixpkgs.nixlore.dev>
In-Reply-To: <424675.rc2415717906@nixpkgs.nixlore.dev>
References: <424675@nixpkgs.nixlore.dev> <424675.rc2415717906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424675#discussion_r2464269507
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

If no alternative solution is suggested, I'll revert this change in a few days.
