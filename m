From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: restore GSSAPI authentication plugins
Date: Fri, 11 Dec 2026 19:58:18 +0000
Message-ID: <600720.rc4893144371@nixpkgs.nixlore.dev>
In-Reply-To: <600720.rc4892714705@nixpkgs.nixlore.dev>
References: <600720@nixpkgs.nixlore.dev> <600720.rc4892714705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600720#discussion_r4893144371
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -184,6 +184,11 @@ let
>            # workaround for https://jira.mariadb.org/browse/MDEV-29925
>            "-Dhave_C__Wl___as_needed="
>          ]
> +        ++ lib.optionals stdenv.hostPlatform.isLinux [
> +          # FindGSSAPI.cmake looks for krb5-config with find_program, which only searches the build
> +          # platform's PATH under strictDeps, so point it at the host libkrb5 explicitly.
> +          "-DKRB5_CONFIG=${lib.getExe' (lib.getDev libkrb5) "krb5-config"}"

Right. FindGSSAPI.cmake skips krb5-config when `GSSAPI_LIBS` and `GSSAPI_FLAVOR` are set, so `preConfigure` now sets them from `$PKG_CONFIG --libs krb5-gssapi krb5`.
