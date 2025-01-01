From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: Downgrade textual to 0.82 temporarily
Date: Wed, 01 Jan 2025 13:16:57 +0000
Message-ID: <365766.rc1900396691@nixpkgs.nixlore.dev>
In-Reply-To: <365766.patch.5c1325e3d550@nixpkgs.nixlore.dev>
References: <365766@nixpkgs.nixlore.dev> <365766.patch.5c1325e3d550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365766#discussion_r1900396691
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
> @@ -40,9 +60,18 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      (
> +        (textual-textarea.override {
> +          textual = textual_0_82;
> +        }).overrideAttrs
> +        (_: {
> +          disabledTestPaths = [ "tests/functional_tests" ];
> +        })
> +      )

We can have a smaller diff, here:

```suggestion
      (textual-fastdatatable.override { textual = textual_0_82; })
      ((textual-textarea.override { textual = textual_0_82; }).overrideAttrs (_: {
        disabledTestPaths = [ "tests/functional_tests" ];
      }))
```

This is also more readable IMO.
