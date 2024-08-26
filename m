From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importCargoLock: add support for patches
Date: Mon, 26 Aug 2024 21:04:51 +0000
Message-ID: <337538.rc1731826846@nixpkgs.nixlore.dev>
In-Reply-To: <337538.patch.0afcab8eef47@nixpkgs.nixlore.dev>
References: <337538@nixpkgs.nixlore.dev> <337538.patch.0afcab8eef47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337538#discussion_r1731826846
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -41,12 +43,33 @@ let
> [...]
> +          };
> +    }
> +  );
> +
> +  # shadows args.lockFile
> +  lockFile = if patches != null then lockFile' else args.lockFile;
> +  # shadows args.lockFileContents
> +  lockFileContents = if patches != null then builtins.readFile lockFile else lockFileContents';

If patches are used then `readFile lockFile` requires IFD, so maybe there should also be an option for `allowIFD` or not inherit the patches automatically?
