From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/vaultwarden-litestream: init
Date: Fri, 25 Jul 2025 21:25:12 +0000
Message-ID: <421944.rc2232034604@nixpkgs.nixlore.dev>
In-Reply-To: <421944.rc2182057101@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev> <421944.rc2182057101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944#discussion_r2232034604
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden-litestream.nix b/nixos/tests/vaultwarden-litestream.nix
> @@ -0,0 +1,181 @@
> [...]
> +      
> +      # Wait for services to start
> +      machine.wait_for_unit("vaultwarden.service")
> +      machine.wait_for_unit("litestream.service")
> +      machine.wait_for_open_port(8000)
> +      
> +      # Give services time to initialize
> +      time.sleep(5)

sleeps/waits removed
