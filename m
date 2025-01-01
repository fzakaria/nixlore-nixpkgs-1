From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: Downgrade textual to 0.82 temporarily
Date: Wed, 01 Jan 2025 13:13:57 +0000
Message-ID: <365766.rc1900396228@nixpkgs.nixlore.dev>
In-Reply-To: <365766.patch.5c1325e3d550@nixpkgs.nixlore.dev>
References: <365766@nixpkgs.nixlore.dev> <365766.patch.5c1325e3d550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365766#discussion_r1900396228
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
> @@ -2,14 +2,31 @@
> [...]
> +        rev = "refs/tags/v${version}";
> +        hash = "sha256-belpoXQ+CkTchK+FjI/Ur8v4cNgzX39xLdNfPCwaU6E=";
> +      };
> +      disabledTests = old.disabledTests ++ [
> +        "test_selection"
> +      ];
> +    })
> +  );

We can remove the parenthesis here. Also, I think we need to use `overridePythonAttrs`:

```suggestion
  textual_0_82 = python3Packages.textual.overridePythonAttrs (old: rec {
    version = "0.82.0";
    src = fetchFromGitHub {
      owner = "Textualize";
      repo = "textual";
      rev = "refs/tags/v${version}";
      hash = "sha256-belpoXQ+CkTchK+FjI/Ur8v4cNgzX39xLdNfPCwaU6E=";
    };
    disabledTests = old.disabledTests ++ [
      "test_selection"
    ];
  });
```
