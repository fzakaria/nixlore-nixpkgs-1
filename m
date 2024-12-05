From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: add shell completions
Date: Thu, 05 Dec 2024 19:06:27 +0000
Message-ID: <362157.rc1871944590@nixpkgs.nixlore.dev>
In-Reply-To: <362157.patch.a8fd645b0819@nixpkgs.nixlore.dev>
References: <362157@nixpkgs.nixlore.dev> <362157.patch.a8fd645b0819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362157#discussion_r1871944590
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -53,6 +57,13 @@ rustPlatform.buildRustPackage {
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    versionCheckProgram = "${placeholder "out"}/bin/komac";
>  
> +  postInstall = ''

To enable cross compilation, we have to skip generating these in some cases. 

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
