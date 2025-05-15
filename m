From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 06:47:55 +0000
Message-ID: <406825.rc2090408315@nixpkgs.nixlore.dev>
In-Reply-To: <406825.patch.03682f30e544@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.patch.03682f30e544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2090408315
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



Commenting here for the first commit: This gives all the reasons for why we should create the attrpaths for each system and not like hydra...

... but it doesn't actually make that change for CI. Or the change is hidden somewhere, that I couldn't find it.

In https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2089790056 you wrote that this PR "already does this" - but I just can't see where. I would expect `attrpathEvalSystem` to be set somewhere. In fact, I would expect the first commit to default `attrpathEvalSystem` to `evalSystem` and not to `x86_64-linux`. It can then be overriden by hydra emulation mode, if we decide to keep that.
