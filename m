From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 19 Jul 2024 22:55:00 +0000
Message-ID: <328519.rc1685086459@nixpkgs.nixlore.dev>
In-Reply-To: <328519.r2189480773@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.r2189480773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1685086459
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/go.nix b/pkgs/by-name/en/encore/go.nix
> @@ -0,0 +1,80 @@
> [...]
> +    goSrc = fetchFromGitHub {
> +      owner = "golang";
> +      repo = "go";
> +      rev = "release-branch.go${lib.versions.majorMinor finalAttrs.version}";
> +      hash = "sha256-amASGhvBcW90dylwFRC2Uj4kOAOKCgWmFKhLnA9dOgg=";
> +    };
> +  in ''
> +    # delete submodule and replace with the go source

I think it's good practice to ensure the pre- and post- hooks are run for each phase:
```suggestion
    runHook prePatch
    # delete submodule and replace with the go source
```
