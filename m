From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity-tools: make runscript modifiable
Date: Fri, 16 Aug 2024 23:26:39 +0000
Message-ID: <334826.rc1720466971@nixpkgs.nixlore.dev>
In-Reply-To: <334826.patch.51ef09110bf8@nixpkgs.nixlore.dev>
References: <334826@nixpkgs.nixlore.dev> <334826.patch.51ef09110bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334826#discussion_r1720466971
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -85,8 +92,8 @@ lib.makeExtensible (final: {
>              layerClosure = writeClosure (
>                [
>                  bashInteractive
> -                runScriptFile
>                ]
> +              ++ runScriptReferences

I think I finally get it: your aim is to get `runScriptFile`'s dependencies into the image, without holding two copies of the runscript (one in `.singularity.d` and one in `/nix/store`)?
