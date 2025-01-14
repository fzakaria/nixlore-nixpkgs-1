From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ejabberd: fix mod_matrix_gw
Date: Tue, 14 Jan 2025 21:11:15 +0000
Message-ID: <373257.rc1915603304@nixpkgs.nixlore.dev>
In-Reply-To: <373257.rc1912619372@nixpkgs.nixlore.dev>
References: <373257@nixpkgs.nixlore.dev> <373257.rc1912619372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373257#discussion_r1915603304
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xmpp/ejabberd.nix b/nixos/tests/xmpp/ejabberd.nix
> @@ -275,9 +282,16 @@ import ../make-test-python.nix (
> [...]
> +                  key_name: MATRIX_KEY_NAME
> +                  key: MATRIX_SECRET
>              '';
>            };
>  
> +          systemd.services.ejabberd.serviceConfig.EnvironmentFile = pkgs.writeText "ejabberd.env" ''
> +            EJABBERD_MACRO_MATRIX_KEY_NAME=key1
> +            EJABBERD_MACRO_MATRIX_SECRET=SU4mu/j8b8A1i1EdyxIcKlFlrp+eSRBIlZwGyHP7Mfo=

It's just a test
