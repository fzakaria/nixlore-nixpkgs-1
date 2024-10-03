From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:44:49 +0000
Message-ID: <346043.rc1786082319@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.8f8e240965a7@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.8f8e240965a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786082319
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
> @@ -0,0 +1,90 @@
> [...]
> +  in
> +  stdenv'.mkDerivation (
> +    lib.flip lib.extends attrs' (
> +      self: super:
> +      assert super ? releaseName;
> +      let
> +        inherit (super) releaseName;
> +        info = (lib.importJSON ./versions.json).${releaseName};

Float `lib.importJSON ./versions.json` out above even the argument list at the top of the file and it will be cached across calls to `mkAppleDerivation` rather than reading and parsing the file every time. (Thanks to @infinisil for pointing this out on another PR.)
