From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 23 Jun 2025 03:21:11 +0000
Message-ID: <416840.rc2160646322@nixpkgs.nixlore.dev>
In-Reply-To: <416840.rc2160633584@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.rc2160633584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2160646322
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -584,6 +516,163 @@ in
> [...]
> +            myhostname = mkOption {
> +              type = with types; nullOr types.str;
> +              default = null;
> +              example = "mail.example.com";
> +              description = ''
> +                The fully-qualified domain name of the system.
> +
> +                Leave unset for Postfix to populate this value with the local hostname.

Would moving to hostname be more correct? Nah, that's usually only the first part of the fqdn.

```
❯ postconf -d | grep "^myhostname"

postconf: warning: open /etc/postfix/master.cf: No such file or directory
myhostname = gaia.localdomain
```

> The internet hostname of this mail system. The default is to use the fully-qualified domain name (FQDN) from gethostname(), or to use the non-FQDN result from gethostname() and append ".$[mydomain](https://www.postfix.org/postconf.5.html#mydomain)". $[myhostname](https://www.postfix.org/postconf.5.html#myhostname) is used as a default value for many other configuration parameters.

https://www.postfix.org/postconf.5.html#myhostname
