From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotosocial: 0.17.4 -> 0.18.1
Date: Sun, 23 Feb 2025 16:17:56 +0000
Message-ID: <384538.rc1966826672@nixpkgs.nixlore.dev>
In-Reply-To: <384538.patch.6f3912bfd339@nixpkgs.nixlore.dev>
References: <384538@nixpkgs.nixlore.dev> <384538.patch.6f3912bfd339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384538#discussion_r1966826672
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/gotosocial.nix b/nixos/tests/web-apps/gotosocial.nix
> @@ -21,9 +22,11 @@
>      machine.wait_for_unit("gotosocial.service")
>      machine.wait_for_unit("postgresql.service")
>      machine.wait_for_open_port(8081)
> +    # Database migrations are running, wait until gotosocial no longer serves 503
> +    machine.wait_until_succeeds("curl -sS -f http://localhost:8081/readyz", timeout=300)

Didn't know about this ready endpoint. Great improvement to the tests!
