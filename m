From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.proto3-wire: support tasty-quickcheck 0.11
Date: Sun, 19 Jan 2025 17:29:11 +0000
Message-ID: <374900.rc1921599113@nixpkgs.nixlore.dev>
In-Reply-To: <374900.patch.0d3cdffc196c@nixpkgs.nixlore.dev>
References: <374900@nixpkgs.nixlore.dev> <374900.patch.0d3cdffc196c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374900#discussion_r1921599113
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3016,6 +3016,12 @@ self: super: {
>        '' + (drv.postPatch or "");
>      }) (doJailbreak (addExtraLibrary pkgs.pkg-config (addExtraLibrary pkgs.poppler super.pdftotext)));
>  
> +  proto3-wire = appendPatch (fetchpatch {
> +    # https://github.com/awakesecurity/proto3-wire/pull/109
> +    url = "https://github.com/awakesecurity/proto3-wire/commit/9b20abe8d7e48b08b7114d14ee0d04bbb83a6421.patch";

Hm we could use `b32f3db6f8d36ea0708fb2f371f62d439ea45b42` now which is part of master. Not sure when/if these PR revs are garbage collected.
