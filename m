From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Sun, 15 Sep 2024 16:09:04 +0000
Message-ID: <339921.rc1760105914@nixpkgs.nixlore.dev>
In-Reply-To: <339921.rc1760049602@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev> <339921.rc1760049602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#discussion_r1760105914
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  avante-nvim-lib = rustPlatform.buildRustPackage {
> +    pname = "avante-nvim-lib";
> +    inherit version src meta;
> +    cargoLock = {
> +      lockFile = ./Cargo.lock;
> +      outputHashes = {
> +        "mlua-0.10.0-beta.1" = "sha256-ZEZFATVldwj0pmlmi0s5VT0eABA15qKhgjmganrhGBY=";

it's specified in Cargo.lock
mlua is special here because it's fetched straight from git repo instead from crates.io
