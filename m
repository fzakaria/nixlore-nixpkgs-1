From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Wed, 23 Oct 2024 21:04:03 +0000
Message-ID: <350085.rc1813578446@nixpkgs.nixlore.dev>
In-Reply-To: <350085.patch.38bc6ac8f9d1@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev> <350085.patch.38bc6ac8f9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#discussion_r1813578446
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -358,7 +356,7 @@ in
>            "transmission/${downloadsDir}"
>            "transmission/${watchDir}"
>          ];
> -        StateDirectoryMode = mkDefault 750;
> +        StateDirectoryMode = cfg.downloadDirPermissions;

Please keep 750 and let users add themselves to the transmission group.
