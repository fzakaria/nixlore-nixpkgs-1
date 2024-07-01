From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Mon, 01 Jul 2024 12:17:17 +0000
Message-ID: <319008.rc1660961999@nixpkgs.nixlore.dev>
In-Reply-To: <319008.patch.e02af181fc6d@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev> <319008.patch.e02af181fc6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#discussion_r1660961999
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +          swaggerUiVersion = "5.17.12";
> +
> +          swaggerUi = fetchurl {
> +            url = "https://github.com/swagger-api/swagger-ui/archive/refs/tags/v${swaggerUiVersion}.zip";
> +            hash = "sha256-HK4z/JI+1yq8BTBJveYXv9bpN/sXru7bn/8g5mf2B/I=";
> +          };
> +        in
> +        "file://${swaggerUi}";

I see there's something called `swagger-ui-bundle` in `python3Packages` but no source build. Can we eventually migrate the mistral-rs package to use a top-level attribute instead of the ad hoc fetchurl?..
