From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Mon, 17 Nov 2025 19:35:19 +0000
Message-ID: <423867.rc2535296532@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.23d92890e0d3@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.23d92890e0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2535296532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/dawarich.nix b/nixos/tests/web-apps/dawarich.nix
> @@ -0,0 +1,89 @@
> [...]
> +    # Get API key via ruby console
> +    api_key = machine.succeed("""
> +      dawarich-rails runner "puts User.find_by(email: 'demo@dawarich.app').api_key"
> +    """).strip()
> +
> +    res = machine.succeed(f"""
> +      curl -f -H 'Authorization: Bearer {api_key}' http://localhost/api/v1/users/me
> +    """)

the code would be easier to read when we used single line strings
