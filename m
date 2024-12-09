From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 09 Dec 2024 19:36:02 +0000
Message-ID: <347797.rc1876589892@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc1875466032@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc1875466032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1876589892
X-GitHub-Login: maevii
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

I have, VPP seems to use a completely custom config format that's not even standardized (nevermind available in `pkgs.formats`). If you find a way to make it work that'd be great, but I think we're stuck with the custom parser.
