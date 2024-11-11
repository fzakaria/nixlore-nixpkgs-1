From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Mon, 11 Nov 2024 08:45:22 +0000
Message-ID: <355010.rc1836146322@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1836142739@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1836142739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1836146322
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/postgresql.nix b/nixos/tests/postgresql/postgresql.nix
> @@ -26,6 +26,15 @@ let
>      INSERT INTO sth (id) VALUES (1);
>      CREATE TABLE xmltest ( doc xml );
>      INSERT INTO xmltest (doc) VALUES ('<test>ok</test>'); -- check if libxml2 enabled
> +    -- check if hardening gets relaxed
> +    CREATE EXTENSION plv8;
> +    DO $$
> +      let xs = [];
> +      for (let i = 0, n = 4000000000; i < n; i++) {

Also maybe add a comment that this is trying to trigger V8 JIT, to trip up `MemoryDenyWriteExecute`, since we have no guarantee JIT will actually be used.
