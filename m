From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Sat, 14 Dec 2024 03:44:18 +0000
Message-ID: <347792.rc1884765409@nixpkgs.nixlore.dev>
In-Reply-To: <347792.rc1884722722@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev> <347792.rc1884722722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#discussion_r1884765409
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
> @@ -9,44 +9,44 @@
> [...]
> -    })
> -  ];
> +  cargoHash = "sha256-ilCVALy1ofiq6Ak8nBhWusPwRAnD9VgOiOV5PKhF5GQ=";
>  
> -  cargoHash = "sha256-NahnigxJaY2QwWnySCRrnf3JyqZ+7jRA1CpE7ON0OOE=";
> +  postPatch = ''
> +    substituteAll crates/muvm/src/guest/bin/muvm-guest.rs \
> +      --replace-fail "/usr/lib/systemd/systemd-udevd" "${lib.getExe' systemd "systemd-udevd"}"

Done
