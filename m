From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pluginupdate.py: GITHUB_API_TOKEN -> GITHUB_TOKEN; nvim-treesitter/update.py: source from nurr; vimPlugins.nvim-treesitter: update grammars
Date: Sun, 18 May 2025 12:21:34 +0000
Message-ID: <405955.rc2094508057@nixpkgs.nixlore.dev>
In-Reply-To: <405955.patch.34970867e2e6@nixpkgs.nixlore.dev>
References: <405955@nixpkgs.nixlore.dev> <405955.patch.34970867e2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405955#discussion_r2094508057
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -1,66 +1,97 @@
> [...]
> +        log.info(f"Successfully fetched {len(parsers)} parsers")
> +        return parsers
> +    except requests.RequestException as e:
> +        log.error(f"Error fetching parser data: {e}")
> +        raise
> +    except ValueError as e:
> +        log.error(f"Error parsing JSON data: {e}")
> +        raise

Why do you bother catching those errors if you raise them anyway? This just duplicates the error

This is how it will look like
```py
ERROR: Error parsing JSON data: example
Traceback (most recent call last):
  File "/home/perchun/dev/nixpkgs/review/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/./update.py", line 140, in <module>
    generated = update_grammars()
                ^^^^^^^^^^^^^^^^^
  File "/home/perchun/dev/nixpkgs/review/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/./update.py", line 92, in update_grammars
    parsers_info = fetch_nurr_parsers()
                   ^^^^^^^^^^^^^^^^^^^^
  File "/home/perchun/dev/nixpkgs/review/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/./update.py", line 68, in fetch_nurr_parsers
    raise ValueError("example")
ValueError: example
```
