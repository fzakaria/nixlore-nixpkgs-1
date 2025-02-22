From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Sat, 22 Feb 2025 21:52:15 +0000
Message-ID: <362637.rc1966609445@nixpkgs.nixlore.dev>
In-Reply-To: <362637.patch.bbf137877266@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev> <362637.patch.bbf137877266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#discussion_r1966609445
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -170,35 +212,95 @@ stdenv.mkDerivation rec {
> [...]
> +    # node used by cmake
> +    # version in CMakeGlobals.txt (RSTUDIO_NODE_VERSION)
> +    mkdir -p dependencies/common/node
> +    ln -s ${nodejs} dependencies/common/node/18.18.2
>  
> +    # node used at runtime
>      # version in CMakeGlobals.txt (RSTUDIO_INSTALLED_NODE_VERSION)
>      mkdir -p dependencies/common/node

```suggestion
```
this line is unnecessary, I have removed it in the next PR. (don't really want to cause more rebuilds with this PR)
