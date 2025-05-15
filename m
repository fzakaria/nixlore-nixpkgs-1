From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcget: use cargo-tauri.hook
Date: Thu, 15 May 2025 12:22:03 +0000
Message-ID: <407144.rc2091048919@nixpkgs.nixlore.dev>
In-Reply-To: <407144.rc2090538067@nixpkgs.nixlore.dev>
References: <407144@nixpkgs.nixlore.dev> <407144.rc2090538067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407144#discussion_r2091048919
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

Okay so: if you don't use cargo-tauri.hook, you might get a different binary name then if you used cargo-tauri.hook.
So assuming we want to use cargo-tauri.hook, we need to set mainProgram to the new binary name.

I could add `ln -s $out/bin/LRCGET $out/bin/lrcget`
to make an alias, though, if you want me to.
