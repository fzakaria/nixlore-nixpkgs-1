From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Budgie Desktop 10.9
Date: Mon, 29 Jan 2024 00:03:10 +0000
Message-ID: <284633.rc1468968528@nixpkgs.nixlore.dev>
In-Reply-To: <284633.patch.93aa00253e72@nixpkgs.nixlore.dev>
References: <284633@nixpkgs.nixlore.dev> <284633.patch.93aa00253e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284633#discussion_r1468968528
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/core/libxfce4windowing/default.nix b/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
> @@ -0,0 +1,15 @@
> +{ lib, mkXfceDerivation }:
> +
> +mkXfceDerivation {
> +  category = "xfce";
> +  pname = "libxfce4windowing";
> +  version = "4.19.2";

(Not a change request) Actually it already requires [x-d-t 4.19](https://github.com/xfce-mirror/libxfce4windowing/blob/76a10eb67e7741886ba101f3891fca4de062aaac/autogen.sh#L10C8-L10C36) but we did not set `XDT_AUTOGEN_REQUIRED_VERSION` in our setup hook, I guess as long as it configures it should be fine, but otherwise you do need to switch to release tarballs as we don't want it to affect the Xfce desktop itself.

---

(Change request) It will still be nice to explicitly list the [build dependencies](https://github.com/xfce-mirror/libxfce4windowing/blob/76a10eb67e7741886ba101f3891fca4de062aaac/configure.ac#L83-L125) in `buildInputs`, and not rely on `wrapGAppsHook` to pull stuff for you ([ref](https://github.com/NixOS/nixpkgs/pull/227825/commits/3fbd18e099f2f619ac3240c803bb0c0264479d3d)).
