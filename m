From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.6.7 -> 5.0.0
Date: Mon, 30 Sep 2024 22:02:51 +0000
Message-ID: <345595.rc1781836298@nixpkgs.nixlore.dev>
In-Reply-To: <345595.patch.fcdc65bc1adf@nixpkgs.nixlore.dev>
References: <345595@nixpkgs.nixlore.dev> <345595.patch.fcdc65bc1adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345595#discussion_r1781836298
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32291,9 +32291,6 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Cocoa;
>    };
>    qbittorrent-nox = qbittorrent.override { guiSupport = false; };
> -  qbittorrent-qt5 = libsForQt5.callPackage ../applications/networking/p2p/qbittorrent {
> -    inherit (darwin.apple_sdk.frameworks) Cocoa;
> -  };

We should put a `throw` in `pkgs/top-level/aliases.nix` to explain why this is missing during evaluation
