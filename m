From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lixPackageSets.lix_2_92`: init
Date: Fri, 28 Mar 2025 20:17:17 +0000
Message-ID: <393444.rc2019293353@nixpkgs.nixlore.dev>
In-Reply-To: <393444.patch.0d079338b2f5@nixpkgs.nixlore.dev>
References: <393444@nixpkgs.nixlore.dev> <393444.patch.0d079338b2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393444#discussion_r2019293353
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
> @@ -299,4 +370,4 @@ stdenv.mkDerivation {
>      outputsToInstall = [ "out" ] ++ lib.optional enableDocumentation "man";
>      mainProgram = "nix";

Before this gets merged, we need `broken = isStatic;` as we lost the ability to build static builds with this packaging, error on x86_64-linux:

`empty-libgcc_eh> /nix/store/ixyyps73w4yrkl40cmxx29q4an6v9n8r-stdenv-linux/setup: line 1763: /nix/store/z22sss0s8yci0m3imwpvqcnvgnylpv5y-x86_64-unknown-linux-musl-binutils-wrapper-2.43.1/bin/ar: No such file or directory`

It would be great if we could fix it before merging it, but no strong blocker.
