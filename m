From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Sat, 16 Dec 2023 09:59:03 +0000
Message-ID: <273807.rc1428760987@nixpkgs.nixlore.dev>
In-Reply-To: <273807.rc1425766360@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.rc1425766360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1428760987
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -1,65 +1,126 @@
> [...]
> +, withSQLite3 ? true
>  }:
>  
> +assert lib.assertMsg (withOpenLDAPAsHDBModule -> withOpenLDAP) ''
> +  OpenLDAP needs to be enabled in order to build the OpenLDAP HDB Module.
> +'';
> +
>  stdenv.mkDerivation rec {

It doesn't look like it's needed at all for now
