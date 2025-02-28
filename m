From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.14.1-alpha
Date: Fri, 28 Feb 2025 20:35:20 +0000
Message-ID: <383162.rc1975981845@nixpkgs.nixlore.dev>
In-Reply-To: <383162.rc1975960077@nixpkgs.nixlore.dev>
References: <383162@nixpkgs.nixlore.dev> <383162.rc1975960077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383162#discussion_r1975981845
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    postFetch = ''
> +      cd "$out"
> +      >$out/COMMIT git rev-parse HEAD
> +      >$out/LOOP_COMMIT sed -ne 's:^\s*github.com/lightninglabs/loop\s\(.*\):\1:p' go.mod
> +      >$out/POOL_COMMIT sed -ne 's:^\s*github.com/lightninglabs/pool\s\(.*\):\1:p' go.mod
> +      >$out/TAP_COMMIT sed -ne 's:^\s*github.com/lightninglabs/taproot-assets\s\(.*\):\1:p' go.mod
> +      find -name .git -print0 | xargs -0 rm -rf
> +    '';

Both the automatic way (using `leaveDotGit=`) and the manual way are used in Nixpkgs:
- Automatic way: `git grep -c -- '-X.*=\$(cat'` (25 packages)
- Manual way: `git grep -c -i -- '-X.*commit.*=\${'` (56 packages)

I don't have strong feeling against the manual way,
but it would be 4 commits (COMMIT, LOOP_COMMIT, POOL_COMMIT, TAP_COMMIT) to manually update, that's why I chose the automatic way to cause less burden on the maintainer @HannahMR, so I'll let her decide.
