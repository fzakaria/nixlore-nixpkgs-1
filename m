From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add support for building fully dm-verity protected images with systemd-repart
Date: Fri, 20 Sep 2024 12:10:23 +0000
Message-ID: <343252.rc1768483168@nixpkgs.nixlore.dev>
In-Reply-To: <343252.rc1768471571@nixpkgs.nixlore.dev>
References: <343252@nixpkgs.nixlore.dev> <343252.rc1768471571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343252#discussion_r1768483168
X-GitHub-Login: WilliButz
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

This approach uses more storage by building the image twice, (once without ESP) but this way we get a separate UKI output with the correct final hash, that can be signed and then re-injected to be used for the final image. I'm not sure how to do this in another way yet. But I'd also be happy to improve this in the future :+1:
