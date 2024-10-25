From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: init at 2.1.2
Date: Fri, 25 Oct 2024 21:58:15 +0000
Message-ID: <347160.rc1817407804@nixpkgs.nixlore.dev>
In-Reply-To: <347160.patch.7367fb0f47cb@nixpkgs.nixlore.dev>
References: <347160@nixpkgs.nixlore.dev> <347160.patch.7367fb0f47cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347160#discussion_r1817407804
X-GitHub-Login: SuperSandro2000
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

This is a good idea except that when the key expires it will break and be no longer reproducible.
