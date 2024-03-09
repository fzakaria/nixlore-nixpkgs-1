From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lldap: bootstrap `jwt_secret` if not provided, lldap: remove emilylange from maintainers
Date: Sat, 09 Mar 2024 18:56:52 +0000
Message-ID: <294540.c1986948834@nixpkgs.nixlore.dev>
In-Reply-To: <294540@nixpkgs.nixlore.dev>
References: <294540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294540#issuecomment-1986948834
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is really bad, because it is trivially easy to generate an admin access token/cookie as attacker, if a jwt_secret is known.
> 
> Is there an upstream issue about it?

Not that I know of.

https://github.com/lldap/lldap/blob/v0.5.0/README.md#with-docker mentions multiple times that `jwt_secret` should be set and the latest version on the `main` branch also mentions and provides https://github.com/lldap/lldap/blob/533d1bcfd0189581c299b59c8120860d1e6f0e89/generate_secrets.sh as helper.

And there is also a start-up warning when using the default (hardcoded) value.

We, on our side, mention `LLDAP_JWT_SECRET_FILE` and `LLDAP_LDAP_USER_PASS_FILE` in the `services.lldap.environment` example, but I, being the author of that module, recently realized that most end users probably won't notice and don't expect a hardcoded default.

We cannot catch this at eval time, because one might use `services.lldap.environmentFile` to set `LLDAP_JWT_SECRET`.
Bootstrapping the secret in runtime if it's missing looks to me like the way to go here.

But I am also open for different solutions.
I just felt like providing one final fix for this issue before removing myself from lldap's maintainers.
