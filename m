From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/heimdal: extend nixos test, fix multitarget principals in acls
Date: Wed, 12 Mar 2025 02:17:44 +0000
Message-ID: <389033.rc1990427476@nixpkgs.nixlore.dev>
In-Reply-To: <389033.patch.757812cb6b45@nixpkgs.nixlore.dev>
References: <389033@nixpkgs.nixlore.dev> <389033.patch.757812cb6b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389033#discussion_r1990427476
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kerberos/heimdal.nix b/nixos/tests/kerberos/heimdal.nix
> @@ -3,63 +3,257 @@ import ../make-test-python.nix (
> [...]
> +          server.send_chars(f"{alice_krb_pw}\n", 0.1)
> +
> +          server.wait_until_tty_matches("1", "Success : Password changed")
> +
> +          server.send_chars("clear\n")
> +      '';
> +
> +    meta.maintainers = pkgs.heimdal.meta.maintainers ++ [ pkgs.lib.maintainers.dblsaiko ];

Just add me to the heimdal package maintainers please.
