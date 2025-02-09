From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Sun, 09 Feb 2025 22:13:04 +0000
Message-ID: <353386.rc1948251635@nixpkgs.nixlore.dev>
In-Reply-To: <353386.patch.8fa08cdc675e@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev> <353386.patch.8fa08cdc675e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#discussion_r1948251635
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      pydantic-settings
> +      httpx
> +      textual-autocomplete
> +      textual
> +    ]
> +    ++ httpx.optional-dependencies.brotli
> +    ++ textual.optional-dependencies.syntax;
> +

```suggestion
    ++ textual.optional-dependencies.syntax;

  nativeCheckInputs =
    [
      versionCheckHook
    ] ++ (with python3Packages; [
      pytestCheckHook
    ]);

```
