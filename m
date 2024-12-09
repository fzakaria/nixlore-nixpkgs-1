From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 09 Dec 2024 07:03:48 +0000
Message-ID: <347797.rc1875466032@nixpkgs.nixlore.dev>
In-Reply-To: <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1875466032
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,543 @@
> [...]
> +      ])
> +      // {
> +        # Since this is a recursive type and the description by default contains
> +        # the description of its subtypes, infinite recursion would occur without
> +        # explicitly breaking this cycle
> +        description = "vpp values (atoms (null, str, int, bool), list of atoms, or attrsets of vpp values)";
> +      };
> +  };

You may have taken this into account already, but have you checked `pkgs.formats.*` to see if there's a compatible config format already available? I'm not sure if all formats have `toFormat` functions, but I thought it was worth pointing out.
For reference: https://github.com/NixOS/nixpkgs/blob/master/nixos%2Fmodules%2Fservices%2Fweb-apps%2Fdashy.nix#L154
