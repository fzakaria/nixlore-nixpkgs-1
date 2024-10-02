From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Wed, 02 Oct 2024 22:26:16 +0000
Message-ID: <344541.rc1785310218@nixpkgs.nixlore.dev>
In-Reply-To: <344541.rc1780187723@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.rc1780187723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1785310218
X-GitHub-Login: teto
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

totally. This will be unblocked by this PR. I prefer it to be done as a follow up though since neovim is a touchy derivation: you quickly know when you break something xD and this has the potential to break configs already (at least for people using the "private/unstable" APIs)
