From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polyml: enable tests
Date: Mon, 30 Oct 2023 15:50:51 +0000
Message-ID: <264385.rc1376446896@nixpkgs.nixlore.dev>
In-Reply-To: <264385.patch.3e320a2ada9e@nixpkgs.nixlore.dev>
References: <264385@nixpkgs.nixlore.dev> <264385.patch.3e320a2ada9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264385#discussion_r1376446896
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
> @@ -24,12 +31,9 @@ stdenv.mkDerivation rec {
> [...]
> -    owner = "polyml";
> -    repo = "polyml";
> -    rev = "v${version}";
> -    sha256 = "sha256-72wm8dt+Id59A5058mVE5P9TkXW5/LZRthZoxUustVA=";
> -  };
> +  doCheck = true;
> +
> +  checkPhase = "make check";

You probably don't need to specify this. The default hook already checks for `make check` and `make test`, and runs whichever one it finds.

https://github.com/NixOS/nixpkgs/blob/bf76c9f706c23d8f39991a0c785fa882e0966064/pkgs/stdenv/generic/setup.sh#L1327-L1334
