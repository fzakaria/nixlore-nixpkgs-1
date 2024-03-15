From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Fri, 15 Mar 2024 14:55:22 +0000
Message-ID: <281576.rc1526414810@nixpkgs.nixlore.dev>
In-Reply-To: <281576.patch.4006c2490f9e@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.patch.4006c2490f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1526414810
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
> @@ -32,31 +47,33 @@ final: _: {
>        {}
>      );
>  
> -  autoAddOpenGLRunpathHook =
> +  autoAddDriverRunpath =

We should also keep an alias around at least for one release cycle. Unfortunately, I don't think `aliases.nix` works with nested package sets and we can't show warnings when evaluating pubilc attributes, so we'll have to just set `autoAddOpenGLRunapthHook = autoAddDriverRunpath;` and rely on release notes/documentation to communicate the change
