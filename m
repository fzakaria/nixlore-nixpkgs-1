From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unicode-paracode: 2.9 -> 3.2.1, make it work with Python 3.13, add test
Date: Sun, 29 Jun 2025 05:46:11 +0000
Message-ID: <420887.rc2173605074@nixpkgs.nixlore.dev>
In-Reply-To: <420887.rc2173574080@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev> <420887.rc2173574080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887#discussion_r2173605074
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
> @@ -9,18 +9,19 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "unicode";

I did test this. With this edit, I get the following:

```console
$ nix run .#unicode-paracode -- z
path '/Users/ilyagr/dev/_library/nixpkgs/pkgs/by-name/un/unicode-paracode' does not contain a 'flake.nix', searching up
warning: Git tree '/Users/ilyagr/dev/_library/nixpkgs' is dirty
error: unable to execute '/nix/store/sm6mz4azrpq85awfzd0ys56mcq2x73kg-unicode-paracode-3.2-1/bin/unicode-paracode': No such file or directory
```

Without your suggested edit, the command works.

If there is a way to change the `pname` but keep the above working, let me know. It might be worth it, for documenting this behavior if nothing else, but might be a separate PR.

Or I could add a comment documenting the fact that `pname` must be `unicode` for `nix run` to work.
