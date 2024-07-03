From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Wed, 03 Jul 2024 11:04:57 +0000
Message-ID: <318015.rc1664011235@nixpkgs.nixlore.dev>
In-Reply-To: <318015.patch.b0437f708af8@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.patch.b0437f708af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1664011235
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postlight-parser/package.nix b/pkgs/by-name/po/postlight-parser/package.nix
> @@ -1,36 +1,53 @@
> [...]
> +  # distributed and wrapped by npmHooks.npmInstallHook
> +  yarnBuildScript = "lint";
> +  postBuild = ''
> +    yarn --offline run rollup -c
> +  '';
> +  # Tries to download stuff from the internet in this phase.
> +  dontNpmPrune = true;
> +

```suggestion
  dontStrip = true;

```
I'm not sure if this is something that will apply to other packages, but at least here:
```
stripping (with command strip and flags -S) in  /nix/store/84pydmm10lh5061grgv3c4509wkffzgk-postlight-parser-2.2.3/lib /nix/store/84pydmm10lh5061grgv3c4509wkffzgk-postlight-parser-2.2.3/bin
fixupPhase completed in 1 minutes 58 seconds
```
The stripping takes ages looking at all the JS files which don't need it.
