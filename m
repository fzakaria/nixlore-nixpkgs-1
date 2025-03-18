From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookstack: 24.12.1 -> 25.05.1, nixos/bookstack: refactor, nixosTests.bookstack: init
Date: Tue, 18 Mar 2025 17:05:30 +0000
Message-ID: <389071.rc2001536246@nixpkgs.nixlore.dev>
In-Reply-To: <389071.patch.84a86b6041c6@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev> <389071.patch.84a86b6041c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071#discussion_r2001536246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bookstack.nix b/nixos/tests/bookstack.nix
> @@ -0,0 +1,53 @@
> [...]
> +          nginx.onlySSL = false;
> +          settings = {
> +            APP_KEY_FILE = "/etc/bookstack-appkey";
> +            LOG_CHANNEL = "stdout";
> +            SITE_OWNER = "mail@example.com";
> +            DB_DATABASE = "bookstack";
> +            DB_USERNAME = "bookstack";
> +            DB_PASSWORD_FILE = "/etc/mysql-pass";

Normally we use writeTextFile here instead.
