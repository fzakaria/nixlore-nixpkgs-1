From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix building with llvm
Date: Tue, 07 Oct 2025 14:06:36 +0000
Message-ID: <329995.rc2410769348@nixpkgs.nixlore.dev>
In-Reply-To: <329995.rc2346498062@nixpkgs.nixlore.dev>
References: <329995@nixpkgs.nixlore.dev> <329995.rc2346498062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329995#discussion_r2410769348
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
> @@ -47,10 +48,33 @@ stdenv.mkDerivation rec {
> [...]
> +          useLLVM = false;
> +        };
> +      };
> +    }).overrideAttrs
> +      (
> +        f: p: {
> +          hardeningDisable = p.hardeningDisable or [ ] ++ [ "stackprotector" ];
> +        }

No, this is blocked by source-highlight and LLVM's unwind being broken. I haven't had time to jump into it. source-highlight will require a new version upstream since it needs a newer libtool and we cant inject one without using an already dropped autotools version.
