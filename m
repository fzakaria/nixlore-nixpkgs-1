From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geo: init at 1.1
Date: Wed, 03 Jul 2024 00:43:07 +0000
Message-ID: <323744.rc1663334379@nixpkgs.nixlore.dev>
In-Reply-To: <323744.patch.b9d66aa85282@nixpkgs.nixlore.dev>
References: <323744@nixpkgs.nixlore.dev> <323744.patch.b9d66aa85282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323744#discussion_r1663334379
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geo/package.nix b/pkgs/by-name/ge/geo/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  vendorHash = "sha256-FXvuojlMZRzi8TIQ2aPiDH7F9c+2dpe4PYzYWljfUIc=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

```suggestion

  passthru = {
    updateScript = nix-update-script { };
    tests.version = testers.testVersion { package = geo; };
  };

```

and a simple test and update script will help make this a bit more maintainable
