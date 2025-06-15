From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Sun, 15 Jun 2025 16:51:59 +0000
Message-ID: <412528.rc2148503650@nixpkgs.nixlore.dev>
In-Reply-To: <412528.rc2147382146@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev> <412528.rc2147382146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2148503650
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2458,6 +2458,8 @@ self: super: with self; {
>  
>    chromadb = callPackage ../development/python-modules/chromadb { };
>  
> +  chromadb_0 = callPackage ../development/python-modules/chromadb/0.nix { };

How does this plan sound:
1. I'll move the chromadb 0.6.3 derivation into its one client (`vectorcode`) under a `let`.
2. I'll revert the chromadb_0 commit
3. I'll edit `chromadb` 1.0.x to put the maturin build hook in `nativeBuildInputs`

Is that acceptable?
