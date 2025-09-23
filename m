From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wild: init at 0.7.0
Date: Tue, 23 Sep 2025 14:35:56 +0000
Message-ID: <414558.rc2372546658@nixpkgs.nixlore.dev>
In-Reply-To: <414558.patch.5a4feee1826a@nixpkgs.nixlore.dev>
References: <414558@nixpkgs.nixlore.dev> <414558.patch.5a4feee1826a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414558#discussion_r2372546658
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wild/package.nix b/pkgs/by-name/wi/wild/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +
> +    tests = callPackage ./adapaterTest.nix { wild = finalAttrs.finalPackage; };

```suggestion
    tests = callPackage ./adapterTest.nix { wild = finalAttrs.finalPackage; };
```
File name is misspelled too.
