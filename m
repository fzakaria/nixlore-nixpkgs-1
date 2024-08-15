From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity-tools: make runscript modifiable
Date: Thu, 15 Aug 2024 18:28:04 +0000
Message-ID: <334826.rc1718825382@nixpkgs.nixlore.dev>
In-Reply-To: <334826.rc1718763592@nixpkgs.nixlore.dev>
References: <334826@nixpkgs.nixlore.dev> <334826.rc1718763592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334826#discussion_r1718825382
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

Here's what I would do instead if we have `runScriptFile.text`:

```nix
runCommand {
  layerClosure = writeClosure (
    [
      bashInteractive
    ]
    ++ (lib.splitString "\n" (writeStringReferencesToFile runScriptFile.text).text)
    ++ contents
  );
  runScriptText = runScriptFile.text;
  passAsFile = [ "runScriptFile" ]
} ''
  ...
  mv "$runScriptText" singularity.d/runscript
''
```

This way, we don't need to instantiate and build the intermediate derivation `runScriptFile` while still getting it into the container. We don't even have to write the `runScript` content twice.
