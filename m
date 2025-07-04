From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: update a few defaults
Date: Fri, 04 Jul 2025 12:47:28 +0000
Message-ID: <369242.c3036141224@nixpkgs.nixlore.dev>
In-Reply-To: <369242@nixpkgs.nixlore.dev>
References: <369242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369242#issuecomment-3036141224
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's better than what I had expected, thank you.

I was about to open a PR to add it to release notes (better late than never), but I think it'd be even better if the error message on upgrading with `dbtype` unset would display a short message including that link -- do you know if that's possible?
Right now one just gets a long trace ending in generic `error: The option `nodes.nextcloud.services.nextcloud.config.dbtype' was accessed but has no value defined. Try setting the option.` error message.

Could we make it so a better message is displayed if `dbtype` isn't set?
I've tried making the default an invalid value and it does error but I'm not sure I'd call this better... Well I guess it's better, but I'm not sure I'd call it good :)
```
       error: A definition for option `nodes.nextcloud.services.nextcloud.config.dbtype' is not of type `one of "sqlite", "pgsql", "mysql"'. Definition values:
       - In `.../nixpkgs/nixos/modules/services/web-apps/nextcloud.nix': "From 25.05 you must set dbtype explicitly. Either set it to sqlite as it used to be, or convert to another type as described in https://docs.nextcloud.com/server/latest/admin_manual/configuration_database/db_conversion.html"
```
