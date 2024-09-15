From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: optional LDAP support
Date: Sun, 15 Sep 2024 19:20:09 +0000
Message-ID: <286793.c2351754646@nixpkgs.nixlore.dev>
In-Reply-To: <286793@nixpkgs.nixlore.dev>
References: <286793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286793#issuecomment-2351754646
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that PR seems to be incomplete and incorrect?
> configure: WARNING: unrecognized options: --with-modprobedir, --with-ldap

1. the flag seems to be `--enable-ldap`, not `--with-ldap`
2. because `cyrus_sasl` isn't a propagated build input of openldap, configure can't find `sasl.h` and only enables basic LDAP support without SASL authentication
