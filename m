From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcget: use cargo-tauri.hook
Date: Thu, 15 May 2025 11:00:18 +0000
Message-ID: <407144.rc2090908805@nixpkgs.nixlore.dev>
In-Reply-To: <407144.rc2090538067@nixpkgs.nixlore.dev>
References: <407144@nixpkgs.nixlore.dev> <407144.rc2090538067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407144#discussion_r2090908805
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -112,7 +111,7 @@ rustPlatform.buildRustPackage rec {
>        anas
>        Scrumplex
>      ];
> -    mainProgram = "lrcget";
> +    mainProgram = "LRCGET";

It's a breaking change, but only if you were using it from the command line directly.

If you use the `.desktop` file, it shouldn't matter what the binary is called, it's essentially just an implementation detail.

If you use `nix run .#lrcget` it should respect the new mainProgram.
