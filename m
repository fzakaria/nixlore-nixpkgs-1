From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: init
Date: Thu, 16 Nov 2023 10:57:33 +0000
Message-ID: <264891.rc1395520905@nixpkgs.nixlore.dev>
In-Reply-To: <264891.patch.ada680bcfa7a@nixpkgs.nixlore.dev>
References: <264891@nixpkgs.nixlore.dev> <264891.patch.ada680bcfa7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264891#discussion_r1395520905
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -596,4 +602,111 @@ in {
> [...]
> +    */
> +    path:
> +    # See the gitTrackedWith implementation for more explanatory comments
> +    let
> +      fetchResult = builtins.fetchGit path;
> +    in
> +    if inPureEvalMode then
> +      throw "lib.fileset.gitTracked: This function is currently not supported in pure evaluation mode, since it currently relies on `builtins.fetchGit`, see https://github.com/NixOS/nix/issues/9292."

```suggestion
      throw "lib.fileset.gitTracked: This function is currently not supported in pure evaluation mode, since it currently relies on `builtins.fetchGit`. See https://github.com/NixOS/nix/issues/9292."
```
