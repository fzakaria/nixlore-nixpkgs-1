From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] peertube: 5.2.1 -> 6.0.3
Date: Tue, 19 Dec 2023 16:04:48 +0000
Message-ID: <273769.rc1431624210@nixpkgs.nixlore.dev>
In-Reply-To: <273769.rc1428884061@nixpkgs.nixlore.dev>
References: <273769@nixpkgs.nixlore.dev> <273769.rc1428884061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273769#discussion_r1431624210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/peertube.nix b/nixos/tests/web-apps/peertube.nix
> @@ -24,6 +24,7 @@ import ../make-test-python.nix ({pkgs, ...}:
>            CREATE ROLE peertube_test LOGIN PASSWORD '0gUN0C1mgST6czvjZ8T9';
>            CREATE DATABASE peertube_local TEMPLATE template0 ENCODING UTF8;
>            GRANT ALL PRIVILEGES ON DATABASE peertube_local TO peertube_test;
> +          ALTER DATABASE peertube_local OWNER TO peertube_test;

but that's what people are likely using, so the test would be accurate.

Also the database should be default utf8.
