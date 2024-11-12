From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Tue, 12 Nov 2024 00:51:11 +0000
Message-ID: <355010.rc1837346110@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1837336211@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1837336211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1837346110
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/postgresql.nix b/nixos/tests/postgresql/postgresql.nix
> @@ -26,6 +26,16 @@ let
> [...]
> +    CREATE EXTENSION plv8;
> +    -- try to trigger the V8 JIT, which requires MemoryDenyWriteExecute
> +    DO $$
> +      let xs = [];
> +      for (let i = 0, n = 4000000000; i < n; i++) {
> +          xs.push(Math.round(Math.random() * n))
> +      }
> +      console.log(Math.sum(xs));

Applied and tested that it actually triggers the JIT. Thank you!
