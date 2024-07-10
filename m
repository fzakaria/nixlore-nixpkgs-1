From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Wed, 10 Jul 2024 02:11:42 +0000
Message-ID: <325926.rc1671460894@nixpkgs.nixlore.dev>
In-Reply-To: <325926.rc1671420869@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev> <325926.rc1671420869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#discussion_r1671460894
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
> @@ -10,58 +18,50 @@
>  , python3
>  
>  # Extra Arguments
> -, type ? ""
> +, withLdap ? false, openldap
> +, withLibedit ? true, libedit

Ultimately, the reason we used to have `libOnly` was to avoid `bison` and `libedit` dependencies. Using those makes it much harder to break the cycle `fetchurl -> curl -> krb5 -> fetchurl`. However, we don't need to construct a custom build plan to get rid of those dependencies:

  1. `libedit` is actually an optional dependency if you just disable it with a `configure` flag, so I made it optional and had `fetchurl` disable it.
  2. `bison` has a large build-time closure, but `byacc` has a tiny one. Thankfully, `krb5` says it can use either one, so I switched to `byacc` to make it very easy to break the cycle.
