From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.dropEnd`
Date: Fri, 03 Jan 2025 21:12:05 +0000
Message-ID: <370558.rc1902170822@nixpkgs.nixlore.dev>
In-Reply-To: <370558.patch.782a0e658173@nixpkgs.nixlore.dev>
References: <370558@nixpkgs.nixlore.dev> <370558.patch.782a0e658173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370558#discussion_r1902170822
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -854,6 +854,30 @@ runTests {
>      ([ 1 2 3 ] == (take 4 [  1 2 3 ]))
>    ];
>  
> +  testDrop = let inherit (lib) drop; in testAllTrue [
> +    # list index -1 is out of bounds
> +    # ([ 1 2 3 ] == (drop (-1) [  1 2 3 ]))

```suggestion
    # ([ 1 2 3 ] == (drop (-1) [ 1 2 3 ]))
```
