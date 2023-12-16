From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] peertube: 5.2.1 -> 6.0.3
Date: Sat, 16 Dec 2023 21:12:14 +0000
Message-ID: <273769.rc1428925449@nixpkgs.nixlore.dev>
In-Reply-To: <273769.rc1428884061@nixpkgs.nixlore.dev>
References: <273769@nixpkgs.nixlore.dev> <273769.rc1428884061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273769#discussion_r1428925449
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/peertube.nix b/nixos/tests/web-apps/peertube.nix
> @@ -24,6 +24,7 @@ import ../make-test-python.nix ({pkgs, ...}:
>            CREATE ROLE peertube_test LOGIN PASSWORD '0gUN0C1mgST6czvjZ8T9';
>            CREATE DATABASE peertube_local TEMPLATE template0 ENCODING UTF8;
>            GRANT ALL PRIVILEGES ON DATABASE peertube_local TO peertube_test;
> +          ALTER DATABASE peertube_local OWNER TO peertube_test;

The `ensureDBOwnership` instruction is converted to a similar sql command.
