From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lixPackageSets.lix_2_92`: init
Date: Fri, 28 Mar 2025 20:40:30 +0000
Message-ID: <393444.rc2019323250@nixpkgs.nixlore.dev>
In-Reply-To: <393444.rc2019293353@nixpkgs.nixlore.dev>
References: <393444@nixpkgs.nixlore.dev> <393444.rc2019293353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393444#discussion_r2019323250
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
> @@ -299,4 +370,4 @@ stdenv.mkDerivation {
>      outputsToInstall = [ "out" ] ++ lib.optional enableDocumentation "man";
>      mainProgram = "nix";

After fucking around with it a bit, I discovered:

We are building a static LLVM (????????) and 2 Lix (??????????) due to splicing confusion I think. We need to sprinkle more `buildPackages` in some places.
