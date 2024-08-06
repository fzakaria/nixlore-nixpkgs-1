From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Tue, 06 Aug 2024 20:04:14 +0000
Message-ID: <301350.rc1706052919@nixpkgs.nixlore.dev>
In-Reply-To: <301350.r2222144584@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.r2222144584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1706052919
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/replace-in-path/default.nix b/pkgs/test/replace-in-path/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      ''
> +        grep -e "unsubstituted Nix identifiers.*source.txt" $failed/testBuildFailure.log
> +        grep -F "@whatIsThis@" $failed/testBuildFailure.log
> +        grep -F "@It'sOdd2Me@" $failed/testBuildFailure.log
> +        grep -F 'more precise `substitute` function' $failed/testBuildFailure.log
> +
> +        # Shouldn't see irrelevant details.
> +        grep -q -v -e "Header|before|middle|after|Trailer" $failed/testBuildFailure.log

This doesn't quite do what you think it does.

Add `-E` for `p|q` in the regex:

```diff
-        grep -q -v -e "Header|before|middle|after|Trailer" $failed/testBuildFailure.log
+        grep -q -v -E -e "Header|before|middle|after|Trailer" $failed/testBuildFailure.log
```

Remove `-v` because

```console
$ (echo Header.; echo unrelated) | grep -v -E "Header|before|middle|after|Trailer"; echo $?
unrelated
0

```

`v` only inverts the match, like inverting the regex, but not inverting the result.

```suggestion
        ! grep -q -E "Header|before|middle|after|Trailer" $failed/testBuildFailure.log
```
