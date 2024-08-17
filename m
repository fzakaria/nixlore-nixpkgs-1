From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity-tools: make runscript modifiable
Date: Sat, 17 Aug 2024 08:37:56 +0000
Message-ID: <334826.rc1720741062@nixpkgs.nixlore.dev>
In-Reply-To: <334826.rc1718763592@nixpkgs.nixlore.dev>
References: <334826@nixpkgs.nixlore.dev> <334826.rc1718763592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334826#discussion_r1720741062
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -82,7 +83,17 @@ rec {
> [...]
> +              [
> +                bashInteractive
> +                # runScript references
> +                # TODO(@ShamrockLee):
> +                # Implement fine-grain reference parsing with writeStringReferencesToFile
> +                # once we make writers.makeScriptWriter expose the .text attribute.
> +                (writeDirectReferencesToFile runScriptFile)
> +              ]

> > string context
>
> Oy vey, I'd rather not rely on string contexts. E.g. TVix will not implement them

Thanks for letting me know. The new implementation checks whether `builtins.getContext` is supported before choosing the referencing approach.
