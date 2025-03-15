From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildVscodeExtension: support `finalAttrs` through `lib.extendMkDerivation`
Date: Sat, 15 Mar 2025 17:56:40 +0000
Message-ID: <390180.rc1997143144@nixpkgs.nixlore.dev>
In-Reply-To: <390180.rc1997077680@nixpkgs.nixlore.dev>
References: <390180@nixpkgs.nixlore.dev> <390180.rc1997077680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390180#discussion_r1997143144
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -9,38 +9,36 @@
> [...]
> +  buildVscodeExtension = lib.extendMkDerivation {
> +    constructDrv = stdenv.mkDerivation;
> +    excludeDrvArgNames = [
> +      "vscodeExtUniqueId"
> +    ];
> +    extendDrvArgs =
> +      finalAttrs:
> +      {

OK fair enough, I have added it back and made a new commit removing it.
