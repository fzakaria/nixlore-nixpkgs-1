From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Tue, 19 Mar 2024 17:52:23 +0000
Message-ID: <295946.rc1530840411@nixpkgs.nixlore.dev>
In-Reply-To: <295946.rc1528851173@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev> <295946.rc1528851173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#discussion_r1530840411
X-GitHub-Login: fricklerhandwerk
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

Please don't @mention in commits, this will spam notifications on merges and such.
