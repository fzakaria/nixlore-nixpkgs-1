From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-parallel: remove linux platform restriction, add update script, add version check hook
Date: Fri, 20 Jun 2025 23:48:45 +0000
Message-ID: <417839.rc2159768369@nixpkgs.nixlore.dev>
In-Reply-To: <417839.patch.02e74dfd6dad@nixpkgs.nixlore.dev>
References: <417839@nixpkgs.nixlore.dev> <417839.patch.02e74dfd6dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417839#discussion_r2159768369
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-parallel/package.nix b/pkgs/by-name/ru/rust-parallel/package.nix
> @@ -19,6 +21,11 @@ rustPlatform.buildRustPackage rec {
>    useFetchCargoVendor = true;
>    cargoHash = "sha256-wJtXYx2mncOnnUep4CMFt+1mK1vMyhYFCQM/2B9m6zY=";
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;

```suggestion
  doInstallCheck = true;
  versionCheckProgramArg = "--version";
```

otherwise the `versionCheckHook` would first run the program with `--help` before trying `--version` (see the [ofborg logs](https://logs.ofborg.org/?key=nixos/nixpkgs.417839&attempt_id=72833edb-0bd4-4210-9271-7835888cb049))
