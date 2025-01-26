From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: correct versionCheckHook use
Date: Sun, 26 Jan 2025 16:03:26 +0000
Message-ID: <376275.rc1929809053@nixpkgs.nixlore.dev>
In-Reply-To: <376275.rc1929222106@nixpkgs.nixlore.dev>
References: <376275@nixpkgs.nixlore.dev> <376275.rc1929222106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376275#discussion_r1929809053
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
> @@ -87,6 +86,14 @@ stdenv.mkDerivation (finalAttrs: {
>      zlib
>    ];
>  
> +  # FIXME: error when running `env -i envision`:
> +  # "HOME env var not defined: NotPresent"
> +  doInstallCheck = false;

correct, it is no longer a silent no-op, but also it doesn't work due to requiring HOMe
