From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Sat, 14 Dec 2024 19:53:41 +0000
Message-ID: <357523.rc1885371182@nixpkgs.nixlore.dev>
In-Reply-To: <357523.patch.63f92758b14a@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.patch.63f92758b14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1885371182
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/hot-resize.nix b/nixos/modules/services/system/hot-resize.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +        echo "Current size:"
> +        df -h "$mountpoint"
> +        echo "---"
> +      }
> +
> +      process_device "$@"
> +    '';

This is small for now, but in the future, as this module gets bigger, you may want to consider splitting the bash part into a separate file.
