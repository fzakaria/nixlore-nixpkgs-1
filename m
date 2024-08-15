From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity-tools: make runscript modifiable
Date: Thu, 15 Aug 2024 18:35:07 +0000
Message-ID: <334826.rc1718834026@nixpkgs.nixlore.dev>
In-Reply-To: <334826.rc1718763592@nixpkgs.nixlore.dev>
References: <334826@nixpkgs.nixlore.dev> <334826.rc1718763592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334826#discussion_r1718834026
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

We could achieve this by switching back to `writeShellScript` to construct `runScriptFile`, but I prefer to fix the `writer.makeScriptWriter` to keep using the unified interface of `writers.writeBash`.
