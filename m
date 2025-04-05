From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix unreproducible build (manpage dates, fish completions)
Date: Sat, 05 Apr 2025 08:48:33 +0000
Message-ID: <396150.rc2029815204@nixpkgs.nixlore.dev>
In-Reply-To: <396150.rc2029809887@nixpkgs.nixlore.dev>
References: <396150@nixpkgs.nixlore.dev> <396150.rc2029809887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396150#discussion_r2029815204
X-GitHub-Login: 3pleX-dev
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

I also noticed that kitty in nixpkgs is out of date—it's currently at version 0.40.1, while the latest upstream release is 0.41.1. Would you like me to open a separate issue for updating it?
