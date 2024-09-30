From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Mon, 30 Sep 2024 17:24:59 +0000
Message-ID: <345554.rc1781509595@nixpkgs.nixlore.dev>
In-Reply-To: <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1781509595
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +    nativeBuildInputs = with rustPlatform; [
> +      maturinBuildHook
> +      cargoSetupHook
> +    ];
> +
> +    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
> +    pythonImportsCheck = [ "unblob_native" ];

IDK if I should put in a separate file or to add it to python3Packages. It is a quite stable and slowly moving code, that's why we keep it in a separate repo upstream.
