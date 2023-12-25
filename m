From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] addOpenGLRunpath: deprecate
Date: Mon, 25 Dec 2023 12:48:14 +0000
Message-ID: <275241.rc1436082805@nixpkgs.nixlore.dev>
In-Reply-To: <275241@nixpkgs.nixlore.dev>
References: <275241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275241#discussion_r1436082805
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
> @@ -32,18 +32,6 @@ final: _: {
>        {}
>      );
>  
> -  autoAddOpenGLRunpathHook =

Looking at
https://gist.github.com/GrahamcOfBorg/5e54dc934ffe416fcb2645c003afdc4c#file-output-path-comparison-L60 (and also to stay compatible for a while) we'll need to

`autoAddOpenGLRunpathHook = final.pkgs.autoAddDriverRunpathHook` in `cudaPackages`
