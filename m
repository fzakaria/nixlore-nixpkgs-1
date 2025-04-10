From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espup: 0.14.1 -> 0.15.0
Date: Thu, 10 Apr 2025 09:15:27 +0000
Message-ID: <397517.rc2036894760@nixpkgs.nixlore.dev>
In-Reply-To: <397517.patch.85a3655ba712@nixpkgs.nixlore.dev>
References: <397517@nixpkgs.nixlore.dev> <397517.patch.85a3655ba712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397517#discussion_r2036894760
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/espup/package.nix b/pkgs/by-name/es/espup/package.nix
> @@ -68,22 +66,21 @@ rustPlatform.buildRustPackage rec {
>        --zsh <($out/bin/espup completions zsh)
>    '';
> 
> -  passthru.updateScript = gitUpdater { };

I think this should be
```nix
passthru.updateScript = nix-update-script { };
```
