From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.git-repair: fix package build
Date: Wed, 11 Dec 2024 19:05:09 +0000
Message-ID: <363596.rc1880764212@nixpkgs.nixlore.dev>
In-Reply-To: <363596.patch.18f567c0e476@nixpkgs.nixlore.dev>
References: <363596@nixpkgs.nixlore.dev> <363596.patch.18f567c0e476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363596#discussion_r1880764212
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -870,6 +870,9 @@ self: super: builtins.intersectAttrs super {
>      hinotify = if pkgs.stdenv.hostPlatform.isLinux then self.hinotify else self.fsnotify;
>    });
>  
> +  # needs git to configure
> +  git-repair = addBuildTool pkgs.git super.git-repair;

We need to be mindful of cross compilation.

```suggestion
  git-repair = addBuildTool pkgs.buildPackages.git super.git-repair;
```

Alternatively set `FORCE_GIT_VERSION=${pkgs.git.version}` in `preConfigure`. That would work without ever executing `git`.
