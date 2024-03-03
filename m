From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sun, 03 Mar 2024 21:40:43 +0000
Message-ID: <293058.rc1510405337@nixpkgs.nixlore.dev>
In-Reply-To: <293058.patch.14bc85cffc12@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.patch.14bc85cffc12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1510405337
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,122 @@
> [...]
> +          runtime in a writable XDG_CONFIG_DIRS location like `~/.config`.
> +        '';
> +        default = false;
> +        example = true;
> +      };
> +
> +      highPriority = mkEnableOption "high priority capability for wivrn-server"
> +        // mkOption { default = true; };

I am not quite sure if WiVRn needs this. Monado uses this for asynchronous reprojection, but I *think* this would be handled by the HMD here
