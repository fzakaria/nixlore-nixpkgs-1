From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testers.testEqualContents: use diffoscope instead of diffing find output
Date: Fri, 19 Jul 2024 23:53:20 +0000
Message-ID: <328208.rc1685158591@nixpkgs.nixlore.dev>
In-Reply-To: <328208.patch.b40d043d5a2a@nixpkgs.nixlore.dev>
References: <328208@nixpkgs.nixlore.dev> <328208.patch.b40d043d5a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328208#discussion_r1685158591
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
> @@ -99,117 +99,116 @@ lib.recurseIntoAttrs {
> [...]
> -            echo a >$out/a
> -            echo d >$out/c/d
> -          '';
> -        });
> -      } ''
> +    unequalExe = testers.testBuildFailure (
> +      testers.testEqualContents {
> +        assertion = "Different file mod bits are not recognized as equal";

```suggestion
        assertion = "Different file mode bits are not recognized as equal";
```
