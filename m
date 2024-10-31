From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: init at 2.1.2
Date: Thu, 31 Oct 2024 04:13:31 +0000
Message-ID: <347160.rc1823752041@nixpkgs.nixlore.dev>
In-Reply-To: <347160.rc1817407804@nixpkgs.nixlore.dev>
References: <347160@nixpkgs.nixlore.dev> <347160.rc1817407804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347160#discussion_r1823752041
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq/package.nix b/pkgs/by-name/bi/bisq/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/bisq-network/${pname}/releases/download/v${version}/Bisq-${version}.deb";
> +    sha256 = "0zgv70xlz3c9mrwmiaa1dgagbc441ppk2vrkgard8zjrvk8rg7va";
> +
> +    # Verify the upstream Debian package prior to extraction.
> +    # See https://bisq.wiki/Downloading_and_installing#Verify_installer_file
> +    # This ensures that a successful build of this Nix package requires the Debian

As far as I can tell, there's no way to ensure that a signature was created prior to the key expiring.

GPG does refuse to create a signature using an expired key, but certainly that refusal can be circumvented.

This reveals a weakness in the verification process since there's no way to tell if upstream's deb package was signed with an expired key or not. If I were to modify the package to fail upon detecting an expired key, then it would prevent old versions of the package from building.

Since I have the two public keys in my key ring, I can manually check the expiration dates when updating this package, as a form of mitigation.
