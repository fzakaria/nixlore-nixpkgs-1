From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Thu, 28 Mar 2024 03:33:15 +0000
Message-ID: <299618.rc1542268732@nixpkgs.nixlore.dev>
In-Reply-To: <299618.patch.92c8f64c5e0f@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.patch.92c8f64c5e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1542268732
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/dub-to-nix/default.nix b/pkgs/build-support/dlang/dub-to-nix/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    coreutils
> +    gnugrep
> +    jq
> +    nix
> +  ];
> +in
> +writeShellScriptBin "dub-to-nix" ''
> +  set -euo pipefail

Perhaps use writeShellApplication, it sets these by default and does shellcheck.

AFAICT, all this needs passed is the PATH, so the script itself could probably be spun out into a separate file for easier editing.
