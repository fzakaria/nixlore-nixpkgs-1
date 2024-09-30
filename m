From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Mon, 30 Sep 2024 21:50:50 +0000
Message-ID: <345192.rc1781796764@nixpkgs.nixlore.dev>
In-Reply-To: <345192.patch.3c97ed9d11d9@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev> <345192.patch.3c97ed9d11d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#discussion_r1781796764
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1695,6 +1695,8 @@ mapAliases {
>    xcodebuild6 = throw "'xcodebuild6' has been renamed to/replaced by 'xcodebuild'"; # Added 2023-12-10
>    xdg_utils = xdg-utils; # Added 2021-02-01
>    xen-light = throw "'xen-light' has been renamed to/replaced by 'xen-slim'"; # Added 2024-06-30
> +  xenPackages.xen_4_16 = throw "While Xen 4.16 was still security-supported when it was removed from Nixpkgs, it would have reached its End of Life a couple of days after NixOS 24.11 released. To avoid shipping an insecure version of Xen, the Xen Project Hypervisor Maintenance Team decided to delete the derivation entirely."; # Added 2024-09-29
> +  xenPackages.xen_4_17 = throw "Due to technical challenges involving building older versions of Xen with newer dependencies, the Xen Project Hypervisor Maintenance Team decided to switch to a 'n+n-1' support cycle. As Xen 4.17 would have been the 'n-2' version, it was removed."; # Added 2024-09-29

Hmm, I guess this works as long as `xenPackages` is not meant to exist. But maybe `xenPackages = throw "…use the top‐level packages please…";` is more informative, given people are more likely using the newer versions from this package set if anything anyway?
