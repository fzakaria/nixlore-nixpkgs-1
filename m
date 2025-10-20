From: "zorrobert" <zorrobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: declare ignore patterns (resolves #268282)
Date: Mon, 20 Oct 2025 19:03:39 +0000
Message-ID: <353770.rc2445862089@nixpkgs.nixlore.dev>
In-Reply-To: <353770.rc2429856961@nixpkgs.nixlore.dev>
References: <353770@nixpkgs.nixlore.dev> <353770.rc2429856961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353770#discussion_r2445862089
X-GitHub-Login: zorrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -649,6 +658,23 @@ in
> [...]
> +                      ignorePatterns = mkOption {
> +                        type = types.nullOr (types.listOf types.str);
> +                        default = null;
> +                        description = ''
> +                          Syncthing can be configured to ignore certain files in a folder using ignore patterns.
> +                          Enter them as a list of strings, one string per line.
> +                          Patterns set using the WebUI will be overridden if you define this option.
> +                          If you want to override the ignore patterns to be empty, use `ignorePatterns = []`.

I think it is a good idea to tell the user that just removing the option won't remove the patterns from syncthing. I would describe the problem a bit more, what do you think of the following?

```suggestion
                          If you want to override the ignore patterns to be empty, use `ignorePatterns = []`.
                          Deleting the `ignorePatterns` option will not remove the patterns from Syncthing automatically
                          because patterns are only handled by the module if this option is defined. Either use 
                          `ignorePatterns = []` before deleting the option or remove the patterns afterwards using the WebUI.
```
