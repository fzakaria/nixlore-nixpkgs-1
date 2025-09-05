From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Fri, 05 Sep 2025 11:44:02 +0000
Message-ID: <393512.rc2324874799@nixpkgs.nixlore.dev>
In-Reply-To: <393512.rc2296833812@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev> <393512.rc2296833812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2324874799
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -13,7 +13,7 @@
>    Xaw3d,
>    acl,
>    alsa-lib,
> -  apple-sdk,
> +  apple-sdk_14,

It has additional functionality on newer SDKs. There is no harm in using a newer SDK for a correctly-written application that does runtime  availability checks before using newer APIs, and this appears to do so. However, macOS 14 will be the baseline for 25.11 anyway, so it may not be worth explicitly specifying until they implement optional functionality for newer versions.
