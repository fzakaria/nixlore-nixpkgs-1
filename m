From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Fri, 15 Mar 2024 15:40:24 +0000
Message-ID: <281576.rc1526476739@nixpkgs.nixlore.dev>
In-Reply-To: <281576.rc1526436259@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.rc1526436259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1526476739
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

Yes, I think it's enough to just create the `pkgs/by-name/{autoFixElfFiles,autoAddDriverRunpath}/package.nix`
