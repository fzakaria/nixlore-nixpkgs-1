From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flite: refactor & modernize
Date: Sun, 09 Jun 2024 13:40:56 +0000
Message-ID: <318370.rc1632298426@nixpkgs.nixlore.dev>
In-Reply-To: <318370.patch.995a987f3cab@nixpkgs.nixlore.dev>
References: <318370@nixpkgs.nixlore.dev> <318370.patch.995a987f3cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318370#discussion_r1632298426
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flite/package.nix b/pkgs/by-name/fl/flite/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      # `flite` does have a `--version` command, but it returns 1
> +      command = "flite --help";
> +      package = finalAttrs.finalPackage;
> +    };
> +  };
> +
> +  meta = {
> +    description = "A small, fast run-time speech synthesis engine";

Minor nit: There is an effort to remove indefinite articles from the meta description (#317959) might be nice to include the following change in this PR:
```suggestion
    description = "Small and fast run-time speech synthesis engine";
```
