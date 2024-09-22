From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: add installer test and adapt passthru tests based on the platform
Date: Sun, 22 Sep 2024 16:29:04 +0000
Message-ID: <343756.rc1770589599@nixpkgs.nixlore.dev>
In-Reply-To: <343756.patch.30f11e43df52@nixpkgs.nixlore.dev>
References: <343756@nixpkgs.nixlore.dev> <343756.patch.30f11e43df52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343756#discussion_r1770589599
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -291,6 +283,16 @@ self = stdenv.mkDerivation {
> [...]
> +    } // lib.optionalAttrs stdenv.isLinux {
> +      nixStatic = pkgsStatic.nixVersions.${self_attribute_name};
> +
> +      # Basic smoke tests that needs to pass when upgrading nix.
> +      # Note that this test does only test the nixVersions.stable attribute.
> +      misc = nixosTests.nix-misc.default;
> +      upgrade = nixosTests.nix-upgrade;
> +      simpleUefiGrub = nixosTests.installer.simpleUefiGrub;

Can we use `simpleUefiSystemdBoot` here like the channels do, rather than proliferating use of an unmaintained bootloader? The bootloader shouldn’t matter for testing Nix.
