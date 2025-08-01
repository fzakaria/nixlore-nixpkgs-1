From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Support systemd initrd
Date: Fri, 01 Aug 2025 14:39:10 +0000
Message-ID: <291750.rc2248158400@nixpkgs.nixlore.dev>
In-Reply-To: <291750.patch.db42eeba6b19@nixpkgs.nixlore.dev>
References: <291750@nixpkgs.nixlore.dev> <291750.patch.db42eeba6b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291750#discussion_r2248158400
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -901,6 +899,44 @@ in
> [...]
> +          umount /sysroot/iso
> +          mount -t tmpfs -o size="$fsSize" tmpfs /sysroot/iso
> +          cp -r /tmp-iso/* /sysroot/iso/
> +          umount /tmp-iso
> +          rm -r /tmp-iso
> +        '';
> +      };
> +    };

(This is kind of gross, but I realize that doing anything about it is out of scope for this PR.)
