From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakounePlugins.kakoune-catppuccin: init at 2024-03-29
Date: Tue, 13 Aug 2024 21:39:49 +0000
Message-ID: <328730.rc1715957763@nixpkgs.nixlore.dev>
In-Reply-To: <328730.patch.3212a3719697@nixpkgs.nixlore.dev>
References: <328730@nixpkgs.nixlore.dev> <328730.patch.3212a3719697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328730#discussion_r1715957763
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/overrides.nix b/pkgs/applications/editors/kakoune/plugins/overrides.nix
> @@ -158,4 +158,21 @@ declare-option -hidden str ansi_filter %{'"$out"'/bin/kak-ansi-filter}
>        platforms = platforms.all;
>      };
>    };
> +
> +  kakoune-catppuccin = buildKakounePluginFrom2Nix {
> +    pname = "kakoune-catppuccin";
> +    version = "2024-03-29";

Per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming:

> The version attribute must start with a digit e.g., "0.3.1rc2" or "0-unstable-1970-01-01".
>
> If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.

Following this, the version ought to be this:

```suggestion
    version = "0-unstable-2024-03-29";
```
