From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsix: Fix Font Issues
Date: Fri, 19 Jan 2024 00:14:58 +0000
Message-ID: <281392.rc1458122307@nixpkgs.nixlore.dev>
In-Reply-To: <281392.patch.7de26cd22225@nixpkgs.nixlore.dev>
References: <281392@nixpkgs.nixlore.dev> <281392.patch.7de26cd22225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281392#discussion_r1458122307
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/lsix/default.nix b/pkgs/tools/graphics/lsix/default.nix
> @@ -1,17 +1,17 @@
> [...]
>    pname = "lsix";
>    version = "1.8.2";
>  
>    src = fetchFromGitHub {
>      owner = "hackerb9";
> -    repo = pname;
> -    rev = version;
> +    repo = finalAttrs.pname;

This pattern should never be used, `pname` and `repo` are independent.

```suggestion
    repo = "lsix";
```
