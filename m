From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Thu, 22 Feb 2024 20:56:05 +0000
Message-ID: <289701.rc1499924019@nixpkgs.nixlore.dev>
In-Reply-To: <289701.rc1499872993@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev> <289701.rc1499872993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#discussion_r1499924019
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logiops/package.nix b/pkgs/by-name/lo/logiops/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "logiops";
> +    rev = "v${oldAttrs.version}";
> +    sha256 = "sha256-9nFTud5szQN8jpG0e/Bkp+I9ELldfo66SdfVCUTuekg=";
> +    # In v0.3.0, the `ipcgull` submodule was added as a dependency
> +    # https://github.com/PixlOne/logiops/releases/tag/v0.3.0
> +    fetchSubmodules = true;
> +  };
> +

Running [`nixpkgs-fmt`](https://github.com/nix-community/nixpkgs-fmt) seems to prefer inlining it, although it also seems to prefer moving the `oldAttrs: ` function call to its own line. Would it make more sense to either a) merge it in as it is now, and worry about formatting later, or b) wait until [the Nix formatting RFC](https://discourse.nixos.org/t/rfc-0166-fcp-nix-formatting/40092) gets finalized?
