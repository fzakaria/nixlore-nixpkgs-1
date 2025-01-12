From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ejabberd: fix mod_matrix_gw
Date: Sun, 12 Jan 2025 19:06:54 +0000
Message-ID: <373257.rc1912517524@nixpkgs.nixlore.dev>
In-Reply-To: <373257.patch.82daa4a2a5af@nixpkgs.nixlore.dev>
References: <373257@nixpkgs.nixlore.dev> <373257.patch.82daa4a2a5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373257#discussion_r1912517524
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xmpp/ejabberd.nix b/nixos/tests/xmpp/ejabberd.nix
> @@ -275,9 +281,17 @@ import ../make-test-python.nix (
>                    plugins:
>                      - "pep"
>                  mod_push: {}
> +                mod_matrix_gw:
> +                  host: "matrix.@HOST@"
> +                  key_name: MATRIX_KEY_NAME

Name doesn’t really matter… just substituting `key1` here makes sense for the test.
