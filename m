From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elia: init at 1.10.0
Date: Sat, 07 Dec 2024 23:21:37 +0000
Message-ID: <357585.rc1874579132@nixpkgs.nixlore.dev>
In-Reply-To: <357585.patch.090219b410de@nixpkgs.nixlore.dev>
References: <357585@nixpkgs.nixlore.dev> <357585.patch.090219b410de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357585#discussion_r1874579132
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elia/package.nix b/pkgs/by-name/el/elia/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    version = "0.79.1";
> +    src = fetchFromGitHub {
> +      owner = "Textualize";
> +      repo = "textual";
> +      rev = "v${version}";
> +      hash = "sha256-laGhjlsFWcSgDnTjLSJMdfM6BRZTezIzFSsyVUhpr3Q=";
> +    };
> +  };

```suggestion
  textual = python3Packages.textual.overridePythonAttrs rec {
    version = "0.79.1";
    src = fetchFromGitHub {
      owner = "Textualize";
      repo = "textual";
      tag = "v${version}";
      hash = "sha256-laGhjlsFWcSgDnTjLSJMdfM6BRZTezIzFSsyVUhpr3Q=";
    };
    
    # Fails on aarch64-linux
    # RuntimeError: There is no current event loop in thread 'MainThread'.
    disabledTests = [ "test_wrap_around_selector" ];
  };
```
Also note the change to `tag`. See https://github.com/NixOS/nixpkgs/pull/355973
