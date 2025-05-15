From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 17:43:04 +0000
Message-ID: <406825.rc2091688383@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090408315@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090408315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091688383
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -65,7 +70,8 @@ let
>        # because `--argstr system` would only be passed to the ci/default.nix file!
>        evalSystem,
>        # The path to the `paths.json` file from `attrpathsSuperset`
> -      attrpathFile ? "${attrpathsSuperset}/paths.json",
> +      attrpathFile ? "${attrpathsSuperset { evalSystem = attrpathEvalSystem; }}/paths.json",
> +      attrpathEvalSystem ? "x86_64-linux",

No, I don't think this should be squashed, the split is good. I think we're talking past each other. I now see that you use the `attrpathsSuperset`'s `evalSystem` in **`release-checks.nix`**.

But it's not used in **`eval/default.nix`**. So the default eval still collects attrpaths for linux only, even when evaluating the other platforms. (This probably didn't come up as a problem for you, because you were not actually using the default eval anymore, but the one from release-checks - that was the one comment were you mentioned this was a left-over)

I think part of that first commit should be to change it for the main eval.
