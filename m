From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: fix build for aarch64-darwin
Date: Sat, 06 Jan 2024 15:53:39 +0000
Message-ID: <279185.rc1443790007@nixpkgs.nixlore.dev>
In-Reply-To: <279185.patch.e2bb36a115cf@nixpkgs.nixlore.dev>
References: <279185@nixpkgs.nixlore.dev> <279185.patch.e2bb36a115cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279185#discussion_r1443790007
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovide/default.nix b/pkgs/applications/editors/neovim/neovide/default.nix
> @@ -81,6 +81,11 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
>      darwin.apple_sdk.frameworks.AppKit
>    ];
>  
> + env = lib.optionalAttrs stdenv.isDarwin {

```suggestion
  env = lib.optionalAttrs stdenv.isDarwin {
```
