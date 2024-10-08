From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Tue, 08 Oct 2024 17:35:48 +0000
Message-ID: <347222.rc1792264482@nixpkgs.nixlore.dev>
In-Reply-To: <347222.patch.f946c505ed28@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.patch.f946c505ed28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1792264482
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
> @@ -0,0 +1,396 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "zen-browser";
> +    repo = "desktop";
> +    rev = version;
> +    leaveDotGit = true;
> +    fetchSubmodules = true;
> +    hash = "sha256-PMafouipLdd7fYVPUEoZsJxH+XJLt+BhsLW0aQL394Y=";

Got this error when trying to build:
```shell
error: hash mismatch in fixed-output derivation '/nix/store/y1w9pzjd8vja3p2rcs3bx1jjpqzv60zd-source.drv':
         specified: sha256-PMafouipLdd7fYVPUEoZsJxH+XJLt+BhsLW0aQL394Y=
            got:    sha256-4upfyXdVMu/fyESZTyUo+bydHd+TsSuNAGrmCKLuxIw=
error: 1 dependencies of derivation '/nix/store/lyglr50jdvwmv2dbddxj3360my9m83zh-zen-browser-unwrapped-1.0.1-a.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/71kmxmd2gjgy7vg2xpsm9c438c3dmbwr-zen-browser-1.0.1-a.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dy3sqsg80n1a24syk6wbg5whp623zbi2-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mcgfqpkdn3gzhf12v0cr7cma5yii3p0i-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r53ybaj8vjjmqcs6vcs2vpwxlf2pdbzv-zen-browser-1.0.1-a.7-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wnvm0vnqmf8si1z1qv72p80xmvm8vgjv-home-manager-generation.drv' failed to build
```
