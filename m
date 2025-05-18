From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pluginupdate.py: GITHUB_API_TOKEN -> GITHUB_TOKEN; nvim-treesitter/update.py: source from nurr; vimPlugins.nvim-treesitter: update grammars
Date: Sun, 18 May 2025 13:51:16 +0000
Message-ID: <405955.rc2094532576@nixpkgs.nixlore.dev>
In-Reply-To: <405955.rc2094508057@nixpkgs.nixlore.dev>
References: <405955@nixpkgs.nixlore.dev> <405955.rc2094508057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405955#discussion_r2094532576
X-GitHub-Login: khaneliman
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

Doesn't duplicate an error, it adds comments during debugging. But, I can remove now that I got it working.
