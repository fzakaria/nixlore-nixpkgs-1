From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testers.testEqualContents: use diffoscope instead of diffing find output
Date: Fri, 19 Jul 2024 23:54:06 +0000
Message-ID: <328208.rc1685158926@nixpkgs.nixlore.dev>
In-Reply-To: <328208.patch.b40d043d5a2a@nixpkgs.nixlore.dev>
References: <328208@nixpkgs.nixlore.dev> <328208.patch.b40d043d5a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328208#discussion_r1685158926
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
> @@ -99,117 +99,116 @@ lib.recurseIntoAttrs {
> [...]
> +      }
> +    );
> +
> +    fileDiff =
> +      let
> +        log = testers.testBuildFailure (
> +          testers.testEqualContents {
> +            assertion = "Different files in are not recognized in equal in directories";

```suggestion
            assertion = "Different files are not recognized as equal in subdirectories";
```
