From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Mon, 18 Mar 2024 18:49:42 +0000
Message-ID: <281576.rc1529080610@nixpkgs.nixlore.dev>
In-Reply-To: <281576.patch.4006c2490f9e@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.patch.4006c2490f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1529080610
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
> @@ -32,31 +47,36 @@ final: _: {
>        {}
>      );
>  
> -  autoAddOpenGLRunpathHook =
> +  autoAddDriverRunpath =

I've just learned about `config.allowAliases`: https://github.com/NixOS/nixpkgs/blob/da7c5f11e0e17bb2e75d376c3d46b9c99f6c318a/pkgs/build-support/trivial-builders/default.nix#L629-L630
