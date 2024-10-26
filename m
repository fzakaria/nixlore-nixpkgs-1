From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slint-lsp: 1.5.1 -> 1.8.0
Date: Sat, 26 Oct 2024 15:58:05 +0000
Message-ID: <351029.rc1817876351@nixpkgs.nixlore.dev>
In-Reply-To: <351029.patch.0fd68a31294d@nixpkgs.nixlore.dev>
References: <351029@nixpkgs.nixlore.dev> <351029.patch.0fd68a31294d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351029#discussion_r1817876351
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slint-lsp/package.nix b/pkgs/by-name/sl/slint-lsp/package.nix
> @@ -46,10 +46,13 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  doCheck = false;
> +
>    postInstall = lib.optionalString stdenv.hostPlatform.isLinux  ''
>      patchelf --set-rpath ${lib.makeLibraryPath rpathLibs} $out/bin/slint-lsp
>    '';
>  
> +  # Tests requires `i_slint_backend_testing` which is only a dev dependency
>    dontPatchELF = true;

You inserted the comment for the wrong attribute :sweat_smile:
