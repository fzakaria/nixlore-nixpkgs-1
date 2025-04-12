From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofumpt: use finalAttrs, versionCheckHook
Date: Sat, 12 Apr 2025 21:11:27 +0000
Message-ID: <397908.rc2040741478@nixpkgs.nixlore.dev>
In-Reply-To: <397908.patch.d8e9ce040227@nixpkgs.nixlore.dev>
References: <397908@nixpkgs.nixlore.dev> <397908.patch.d8e9ce040227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397908#discussion_r2040741478
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gofumpt/package.nix b/pkgs/by-name/go/gofumpt/package.nix
> @@ -24,21 +23,17 @@ buildGoModule rec {
> [...]
> -    tests.version = testers.testVersion {
> -      package = gofumpt;
> -      version = "v${version}";
> -    };
> -  };
> +  passthru.updateScript = nix-update-script { };
>  
>    meta = with lib; {

why not remove this with lib?
