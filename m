From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Sun, 29 Sep 2024 21:55:10 +0000
Message-ID: <344541.rc1780187723@nixpkgs.nixlore.dev>
In-Reply-To: <344541.patch.2b42c16efb3f@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.patch.2b42c16efb3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1780187723
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -40,22 +47,59 @@ let
> [...]
> +      python3.pkgs.python.withPackages (ps:
> +      [ ps.pynvim ]
> +      ++ (extraPython3Packages ps)
> +      ++ (lib.concatMap (f: f ps) pluginPython3Packages));
> +
> +    packpathDirs.myNeovimPackages = myVimPackage;
> +
>      wrapperArgsStr = if lib.isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;

Would it be useful to also have a `runtimeInputs` or `dependencies` argument that prepends to PATH via the wrapper?
