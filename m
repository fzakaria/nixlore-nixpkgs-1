From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 24 Oct 2025 14:36:52 +0000
Message-ID: <408414.rc2460808943@nixpkgs.nixlore.dev>
In-Reply-To: <408414.patch.9bfc2e203bf0@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.patch.9bfc2e203bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2460808943
X-GitHub-Login: nekowinston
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

I had to change this to the manually supplied src:
```
  gemini = {
    version = "0.1.0";
    src = fetchFromGitHub {
      owner = "blessanabraham";
      repo = "tree-sitter-gemini";
      rev = "0.1.0";
      hash = "sha256-grWpLh5ozSUct5sSI8M8qnWy72b7ruRuhOpoyswvJuU=";
    };
  };
```
Because the tag is literally `0.1.0` rather than `v0.1.0`, not sure if we could avoid using the escape hatch to the fetcher.
