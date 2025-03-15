From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildVscodeExtension: support `finalAttrs` through `lib.extendMkDerivation`
Date: Sat, 15 Mar 2025 17:57:22 +0000
Message-ID: <390180.rc1997143341@nixpkgs.nixlore.dev>
In-Reply-To: <390180.rc1997077680@nixpkgs.nixlore.dev>
References: <390180@nixpkgs.nixlore.dev> <390180.rc1997077680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390180#discussion_r1997143341
X-GitHub-Login: ShamrockLee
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

As for whether to remove `src` from the set pattern, I don't know if people have reached consensus on it. Some (once heated) discussion can be found in issue #331085.
