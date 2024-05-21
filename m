From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] odoo: fix odoo16; add odoo17
Date: Tue, 21 May 2024 19:16:15 +0000
Message-ID: <312060.rc1608843724@nixpkgs.nixlore.dev>
In-Reply-To: <312060.patch.8306ac3d7e61@nixpkgs.nixlore.dev>
References: <312060@nixpkgs.nixlore.dev> <312060.patch.8306ac3d7e61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312060#discussion_r1608843724
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/odoo/odoo16.nix b/pkgs/applications/finance/odoo/odoo16.nix
> @@ -0,0 +1,115 @@
> [...]
> +    hash = "sha256-Ux8RfA7kWLKissBBY5wrfL+aKKw++5BxjP3Vw0JAOsk="; # odoo
> +  };
> +
> +  # needs some investigation
> +  doCheck = false;
> +
> +  makeWrapperArgs = [
> +    "--prefix" "PATH" ":" "${lib.makeBinPath [ wkhtmltopdf rtlcss ]}"

[`wkhtmltopdf` depends on `qtwebkit`, which has long been unmaintained and marked insecure.](https://github.com/NixOS/nixpkgs/issues/297646) Is it absolutely certain odoo still needs this? Because at the moment, Nixpkgs refuses to evaluate it without enabling insecure packages
