From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofumpt: use finalAttrs, versionCheckHook
Date: Wed, 16 Apr 2025 17:31:01 +0000
Message-ID: <397908.rc2047408127@nixpkgs.nixlore.dev>
In-Reply-To: <397908.rc2040741478@nixpkgs.nixlore.dev>
References: <397908@nixpkgs.nixlore.dev> <397908.rc2040741478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397908#discussion_r2047408127
X-GitHub-Login: katexochen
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

that is a unrelated nit and should be marked as such: https://github.com/NixOS/nixpkgs/blob/f171cc962d2cde6d1e6165f31164023472c67bde/CONTRIBUTING.md?plain=1#L283-L292
