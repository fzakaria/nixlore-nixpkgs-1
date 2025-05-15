From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 16:58:45 +0000
Message-ID: <406825.rc2091621832@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090408315@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090408315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091621832
X-GitHub-Login: winterqt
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

The default was switched in that commit just to split up and provide a motivation for the change that allows you to set it -- of course, it's moot with the following changes, but I think the separation is a nice thing to show how the idea(s) involved. I can always squash if you'd rather.
