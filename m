From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: init at 2.1.0
Date: Wed, 03 Apr 2024 08:33:09 +0000
Message-ID: <296350.rc1549246251@nixpkgs.nixlore.dev>
In-Reply-To: <296350.patch.868e93937c74@nixpkgs.nixlore.dev>
References: <296350@nixpkgs.nixlore.dev> <296350.patch.868e93937c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296350#discussion_r1549246251
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  inherit pname version src;
> +
> +  cargoHash = "sha256-S9y/SLs763CbLE9OiHYYMOaCrP74HSFiWcaukORLUis=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ SystemConfiguration ];
> +
> +  doCheck = true;

i think default `doCheck` for `buildRustPackage` is `true`
