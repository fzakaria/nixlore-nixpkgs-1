From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Mon, 06 Jan 2025 18:39:58 +0000
Message-ID: <371337.rc1904505321@nixpkgs.nixlore.dev>
In-Reply-To: <371337.patch.40a6c466fcb8@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev> <371337.patch.40a6c466fcb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#discussion_r1904505321
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/expect-failure.sh b/pkgs/build-support/testers/expect-failure.sh
> @@ -35,7 +35,28 @@ echo "testBuildFailure: Original builder produced exit code: $r"
>  # -----------------------------------------
>  # Write the build log to the default output
>  #
> -# # from stdenv setup.sh
> +# # based on stdenv setup.sh

I'd say we should just do 2/3 of what `default-builder.sh` does at this stage, namely the loading of the attrs.sh file and then sourcing of stdenv/setup. Of course, running `genericBuild` doesn't make sense.

I assume this could simplify the logic in here quite a bit.

But, we have this comment further up:
```nix
# Requirements:
# This runs before, without and after stdenv. Do not modify the environment;
# especially not before invoking the original builder. For example, use
# "@" substitutions instead of PATH.
# Do not export any variables.
```

I don't quite understand what "before, without and after stdenv" means. Going through the code, I think it would be fine to source stdenv at this stage, i.e. after the original builder ran.

@roberth, you introduced this file and comment - could you give your input here?
