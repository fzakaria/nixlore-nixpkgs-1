From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Mon, 18 Mar 2024 16:08:12 +0000
Message-ID: <295946.rc1528851173@nixpkgs.nixlore.dev>
In-Reply-To: <295946.patch.9fff4c894943@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev> <295946.patch.9fff4c894943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#discussion_r1528851173
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
> @@ -145,10 +170,10 @@ in rec {
> [...]
> -    lib.toList patterns ++ [ ".git" ] ++ [(root + "/.gitignore")];
> +    toList patterns ++ [ ".git" ] ++ [(root + "/.gitignore")];
>  
>    withRecursiveGitignoreFile = patterns: root:
> -    lib.toList patterns ++ [ ".git" ] ++ [(compileRecursiveGitignore root)];
> +    toList patterns ++ [ ".git" ] ++ [(compileRecursiveGitignore root)];
>  
>    # filterSource derivatives

`filter` is used below here as a parameter name. There's no actual overlap -- the parameter name wins, not the `let` binding -- but it made me squeamish, so I scoped the let binding for `filter` to the minimum necessary.
