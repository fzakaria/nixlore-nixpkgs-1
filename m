From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blheli-cohfigurator: init at 1.2.0
Date: Sun, 12 May 2024 20:46:34 +0000
Message-ID: <310820.rc1597711284@nixpkgs.nixlore.dev>
In-Reply-To: <310820.patch.11f6bc1128c3@nixpkgs.nixlore.dev>
References: <310820@nixpkgs.nixlore.dev> <310820.patch.11f6bc1128c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310820#discussion_r1597711284
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blheli-configurator/package.nix b/pkgs/by-name/bl/blheli-configurator/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    url = "https://github.com/blheli-configurator/blheli-configurator/releases/download/${version}/BLHeli-Configurator_linux64_${version}.zip";
> +    sha256 = "1lyyxjf2ql818m59l45nsa4pwqxgwfrlzsg7209r1n5g2f8h36va";
> +  };
> +
> +  icon = fetchurl {
> +    url = "https://raw.githubusercontent.com/blheli-configurator/blheli-configurator/1.2.0/images/icon_128.png";
> +    sha256 = "10miji4q2zlyql65nzq4f643x9b8z1bn9paf42vdpx1w0ma6100g";
> +  };

This should not be an attribute of `mkDerivation`. Maybe move it into `let` block.
