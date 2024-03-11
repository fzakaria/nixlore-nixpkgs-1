From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_3: disable parallel checking
Date: Mon, 11 Mar 2024 09:41:55 +0000
Message-ID: <294932.rc1519414461@nixpkgs.nixlore.dev>
In-Reply-To: <294932.patch.d7f68859379f@nixpkgs.nixlore.dev>
References: <294932@nixpkgs.nixlore.dev> <294932.patch.d7f68859379f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294932#discussion_r1519414461
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -151,15 +151,15 @@ let
> [...]
>      hash = "sha256-EK0pgHDekJFqr0oMj+8ANIjq96WPjICe2s0m4xkUdH4=";
>      patches = [
>        patch-monitorfdhup
>        ./patches/2_3/CVE-2024-27297.patch
>      ];
>      maintainers = with lib.maintainers; [ flokli raitobezarius ];
> -  }).override { boehmgc = boehmgc-nix_2_3; };
> +  }).override { boehmgc = boehmgc-nix_2_3; }).overrideAttrs { enableParallelChecking = false; };

Please add a comment linking to the upstream Nix issue here.
