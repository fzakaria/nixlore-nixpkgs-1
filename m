From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] git-filter-repo: fix broken --help option
Date: Mon, 18 Mar 2024 14:49:09 +0000
Message-ID: <288999.rc1528710825@nixpkgs.nixlore.dev>
In-Reply-To: <288999.patch.f3fbb9d016f3@nixpkgs.nixlore.dev>
References: <288999@nixpkgs.nixlore.dev> <288999.patch.f3fbb9d016f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288999#discussion_r1528710825
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
> @@ -18,6 +22,13 @@ buildPythonPackage rec {
>      hash = "sha256-/hdT4Y8L1tPJtXhoyAEa59BWpuurcGcGOWoV71MScl4=";
>    };
>  
> +  docs = fetchFromGitHub {
> +    owner = "newren";
> +    repo = pname;

```suggestion
    repo = "git-filter-repo";
```
We should not use `repo = pname` pattern. This is because `repo` and `pname` is semantically different.
see also https://github.com/NixOS/nixpkgs/issues/277994
