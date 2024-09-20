From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add support for building fully dm-verity protected images with systemd-repart
Date: Fri, 20 Sep 2024 11:59:33 +0000
Message-ID: <343252.rc1768471571@nixpkgs.nixlore.dev>
In-Reply-To: <343252.patch.942588c6866d@nixpkgs.nixlore.dev>
References: <343252@nixpkgs.nixlore.dev> <343252.patch.942588c6866d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343252#discussion_r1768471571
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
> @@ -0,0 +1,198 @@
> [...]
> +          VerityMatchKey = lib.mkDefault verityMatchKey;
> +          Label = lib.mkDefault "store";
> +        };
> +      };
> +
> +    };
> +
> +    system.build = {

Note: For efficiency in the build process (and storage, specifically), I'd rather add this directly to the repart module (i.e. 2 invocations of `systemd-repart` with some callback inbetween). I don't think this is necessary for this PR though.
