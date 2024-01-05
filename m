From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sendme: init at 0.3.0
Date: Fri, 05 Jan 2024 22:25:56 +0000
Message-ID: <279002.rc1443456542@nixpkgs.nixlore.dev>
In-Reply-To: <279002@nixpkgs.nixlore.dev>
References: <279002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279002#discussion_r1443456542
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sendme/default.nix b/pkgs/tools/networking/sendme/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "n0-computer";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-UaAiHGeSqy4kHO9CZX3kYeECZDo45web6yMbBRVnlhQ=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";

greetings !

unfortunately hydra/ofbord doesn't allow import from derivation. you can read more here https://nixos.org/manual/nix/unstable/language/import-from-derivation

meanwhile, if Cargo.lock doesn't contain any dependencies fetched via git you can/should use `cargoHash` otherwise you will need to vendor/add Cargo.lock file into nixpkgs repository

 more info https://nixos.org/manual/nixpkgs/stable/#compiling-rust-applications-with-cargo
