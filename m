From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix unreproducible build (manpage dates, fish completions)
Date: Sat, 05 Apr 2025 14:50:37 +0000
Message-ID: <396150.rc2029890278@nixpkgs.nixlore.dev>
In-Reply-To: <396150.rc2029809887@nixpkgs.nixlore.dev>
References: <396150@nixpkgs.nixlore.dev> <396150.rc2029809887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396150#discussion_r2029890278
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitty/fix-fish-completion-ordering.patch b/pkgs/by-name/ki/kitty/fix-fish-completion-ordering.patch
> @@ -0,0 +1,18 @@
> [...]
> + 	"strings"
> + 
> + 	"kitty/tools/cli/markup"
> +@@ -22,6 +23,7 @@
> + 	}
> + 	if len(commands) == 0 {
> + 		commands = append(commands, utils.Keys(all_commands)...)
> ++		sort.Strings(commands)

@3pleX-dev I updated it already a couple of days ago, just in the Hydra queue.
