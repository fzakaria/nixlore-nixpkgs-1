From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 12 Dec 2025 11:46:36 +0000
Message-ID: <408414.rc2613938463@nixpkgs.nixlore.dev>
In-Reply-To: <408414.rc2460808943@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.rc2460808943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2613938463
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
> @@ -0,0 +1,771 @@
> [...]
> +    hash = "sha256-/fmg7DfVX62F3sEovFaMs4dTA4rvPexOdQop3257op4=";
> +  };
> +
> +  gemini = {
> +    version = "0.1.0";
> +    url = "github:blessanabraham/tree-sitter-gemini";
> +    hash = "sha256-grWpLh5ozSUct5sSI8M8qnWy72b7ruRuhOpoyswvJuU=";
> +  };

Nice catch. I'll have to check the others for this too. I already had the source cached locally so I missed that.

To prevent the need for a manual source declaration in these cases:
```nix
  gemini = rec {
    version = "0.1.0";
    # Upstream uses direct `0.1.0` tags rather than `v0.1.0`
    url = "github:blessanabraham/tree-sitter-gemini?ref=${version}";
    hash = "sha256-grWpLh5ozSUct5sSI8M8qnWy72b7ruRuhOpoyswvJuU=";
  };

```
