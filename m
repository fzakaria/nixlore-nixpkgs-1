From: "garazdawi" <garazdawi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang_28: 28.0-rc1 -> 28.0-rc2, erlang: stop building web docs
Date: Thu, 20 Mar 2025 20:35:12 +0000
Message-ID: <391632.rc2006417380@nixpkgs.nixlore.dev>
In-Reply-To: <391632.patch.07a47f4744aa@nixpkgs.nixlore.dev>
References: <391632@nixpkgs.nixlore.dev> <391632.patch.07a47f4744aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391632#discussion_r2006417380
X-GitHub-Login: garazdawi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -174,24 +161,9 @@ stdenv.mkDerivation (
> [...]
> -        sed -i "1 s:^.*$:#!$out/bin/escript:" $out/bin/ex_doc
> -        export EX_DOC=$out/bin/ex_doc
> -
> -        mkdir -p $out/lib/erlang/system/doc/assets
> -        cp $src/system/doc/assets/erlang-logo.png $out/lib/erlang/system/doc/assets
> -      '';
> +    preConfigure = ''
> +      ./otp_build autoconf

Since about Erlang/OTP 24 you no longer have to run autoconf, unless the nix build patches any of the configure.ac files.
