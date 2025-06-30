From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galene-stream: init at 0.2.0
Date: Mon, 30 Jun 2025 11:12:33 +0000
Message-ID: <405556.rc2174824308@nixpkgs.nixlore.dev>
In-Reply-To: <405556.rc2174732601@nixpkgs.nixlore.dev>
References: <405556@nixpkgs.nixlore.dev> <405556.rc2174732601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405556#discussion_r2174824308
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
> @@ -208,4 +208,136 @@ in
> [...]
> +
> +        with subtest("galene starts"):
> +            # Starts?
> +            machine.wait_for_unit("galene")
> +
> +            # Keeps running after startup?
> +            machine.sleep(10)
> +            machine.wait_for_unit("galene")

I was *pretty* sure that I had some setup issues early on where Galene would start up fine, but crash shortly afterwards on something, but I can't figure out what the issue was… And we *do* check that it responds properly later on, so I guess this isn't really necessary. Will drop.
