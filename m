From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 1.8.2 -> 2.0.0
Date: Thu, 09 Nov 2023 14:47:45 +0000
Message-ID: <266262.rc1388113868@nixpkgs.nixlore.dev>
In-Reply-To: <266262.patch.f30fdf2d9018@nixpkgs.nixlore.dev>
References: <266262@nixpkgs.nixlore.dev> <266262.patch.f30fdf2d9018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266262#discussion_r1388113868
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apx/default.nix b/pkgs/tools/package-management/apx/default.nix
> @@ -30,25 +30,24 @@ buildGoModule rec {
> [...]
> -      "image": "docker.io/library/ubuntu",
> -      "pkgmanager": "apt",
> -      "distroboxpath": "${distrobox}/bin/distrobox"
> +      "apxPath": "$out/bin/apx",
> +      "distroboxpath": "${distrobox}/bin/distrobox",
> +      "storageDriver": "btrfs"
>      }
>      EOF

Can we just use `substituteInPlace` to modify the upstream configuration file, saving the trouble to update this everytime.
