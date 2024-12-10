From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipass: 1.14.0 -> 1.15.0
Date: Tue, 10 Dec 2024 15:35:21 +0000
Message-ID: <363626.rc1878327450@nixpkgs.nixlore.dev>
In-Reply-To: <363626.rc1878294944@nixpkgs.nixlore.dev>
References: <363626@nixpkgs.nixlore.dev> <363626.rc1878294944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363626#discussion_r1878327450
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multipass/package.nix b/pkgs/by-name/mu/multipass/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    description = "Ubuntu VMs on demand for any workstation";
> +    inherit (commonMeta)
> +      homepage
> +      license
> +      maintainers
> +      platforms
> +      ;
> +  };

Using `//` is more preferred so if `commonMeta` gets attributes removed or added, you don't have to update the inherits. The concern was `meta.position` would be wrong but stdenv isn't that stingent when it tries determining `meta.position`'s value.
