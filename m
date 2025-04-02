From: "in-a-dil-emma" <in-a-dil-emma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Wed, 02 Apr 2025 09:22:40 +0000
Message-ID: <347605.rc2024441089@nixpkgs.nixlore.dev>
In-Reply-To: <347605.rc2022895885@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev> <347605.rc2022895885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#discussion_r2024441089
X-GitHub-Login: in-a-dil-emma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
> @@ -22,12 +62,73 @@ in
> [...]
> +        );
> +        default = null;
> +        example = {
> +          name = "flathub";
> +          url = "https://flathub.org/repo/flathub.flatpakrepo";
> +        };
> +        description = "Flatpak remote to add. If null, no remote will be added automatically.";
> +      };

I suggest using an attrset to declare remotes. IIRC flatpak cannot have duplicate remote names.
