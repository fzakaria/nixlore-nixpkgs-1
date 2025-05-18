From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pluginupdate.py: GITHUB_API_TOKEN -> GITHUB_TOKEN; nvim-treesitter/update.py: source from nurr; vimPlugins.nvim-treesitter: update grammars
Date: Sun, 18 May 2025 12:28:24 +0000
Message-ID: <405955.rc2094509887@nixpkgs.nixlore.dev>
In-Reply-To: <405955.patch.34970867e2e6@nixpkgs.nixlore.dev>
References: <405955@nixpkgs.nixlore.dev> <405955.patch.34970867e2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405955#discussion_r2094509887
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -1,66 +1,97 @@
> [...]
> +        data = response.json()
> +
> +        # Validate the expected structure
> +        if "parsers" not in data:
> +            log.error("JSON data does not contain 'parsers' key. Structure: %s", data.keys())
> +            return []
> +
> +        parsers = data["parsers"]

Why silently fail?
```suggestion
        try:
            parsers = data["parsers"]
        except KeyError:
            raise ValueError(
                "Unexpected response from NURR:\n" + json.dump(data, indent=2)
            )

```
(don't forget to import `json`)
