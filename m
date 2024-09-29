From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fix: use pyproject.toml specified version for dooit's textual
Date: Sun, 29 Sep 2024 04:09:18 +0000
Message-ID: <344344.rc1779902055@nixpkgs.nixlore.dev>
In-Reply-To: <344344.patch.7b14260daacb@nixpkgs.nixlore.dev>
References: <344344@nixpkgs.nixlore.dev> <344344.patch.7b14260daacb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344344#discussion_r1779902055
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
> @@ -33,7 +34,14 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    (python3.pkgs.textual.overrideAttrs (oldAttrs: rec {
> +      version = "0.47.0";
> +      src = fetchPypi {
> +        pname = "textual";
> +        version = "0.47.0";
> +        sha256 = "sha256-YTkSBBqoc55O9yi7KYttAPK/4/5SisZLwMzAb0/2VuA=";
> +      };
> +    }))

```suggestion
 (textual.overridePythonAttrs (oldAttrs: {
      version = "0.47.1";
      src = fetchFromGitHub {
        owner = "Textualize";
        repo = "textual";
        rev = "refs/tags/v0.47.1";
        hash = "sha256-RFaZKQ+0o6ZvfZxx95a1FjSHVJ0VOIAfzkdxYQXYBKU=";
      };
      disabledTests = [
        "test_tracked_slugs"
        "test_textual_env_var"
        "test_register_language"
        "test_register_language_existing_language"
      ];
    }))
```
