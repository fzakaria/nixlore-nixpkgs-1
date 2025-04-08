From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add contents setting to googleComputeImage
Date: Tue, 08 Apr 2025 07:00:50 +0000
Message-ID: <393749.rc2032521195@nixpkgs.nixlore.dev>
In-Reply-To: <393749.patch.38f2ca6b8044@nixpkgs.nixlore.dev>
References: <393749@nixpkgs.nixlore.dev> <393749.patch.38f2ca6b8044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393749#discussion_r2032521195
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -56,6 +56,22 @@ in
> [...]
>        '';
>      };
> +
> +    virtualisation.googleComputeImage.contents = mkOption {
> +      type = with types; listOf attrs;
> +      default = [ ];
> +      description = ''
> +        The files and directories to be placed in the target file system.

nit: adding an example attribute would be nice, probably quicker to parse for at least some people.

(I also think "in the image" might be simpler and easier, as there's only one file system anyway.)
