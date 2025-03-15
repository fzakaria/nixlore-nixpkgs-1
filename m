From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildVscodeExtension: support `finalAttrs` through `lib.extendMkDerivation`
Date: Sat, 15 Mar 2025 17:50:20 +0000
Message-ID: <390180.rc1997135645@nixpkgs.nixlore.dev>
In-Reply-To: <390180.rc1997077680@nixpkgs.nixlore.dev>
References: <390180@nixpkgs.nixlore.dev> <390180.rc1997077680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390180#discussion_r1997135645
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

If I would like to remove it from the set pattern, I would remove it in separate commits. It would be easier to bisect should something unexpected happen.
