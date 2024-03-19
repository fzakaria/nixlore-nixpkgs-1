From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Tue, 19 Mar 2024 16:44:27 +0000
Message-ID: <295946.rc1530739297@nixpkgs.nixlore.dev>
In-Reply-To: <295946.rc1528851173@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev> <295946.rc1528851173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#discussion_r1530739297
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

Oh man, I only saw the "don't open" sign you left just now. I opened it in https://github.com/NixOS/nixpkgs/pull/295946/commits/93ec3ad95e49c1ef9d9e473935d42a2b25092a0b. I think it turned out fine.
