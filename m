From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Fri, 15 Mar 2024 15:10:29 +0000
Message-ID: <281576.rc1526436259@nixpkgs.nixlore.dev>
In-Reply-To: <281576.patch.4006c2490f9e@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.patch.4006c2490f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1526436259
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

The very last question, I promise: why don't we just move `autoFixElfFiles` and `autoAddDriverRunpath` to `pkgs/by-name` right away? We'll have to anyway, eventually
