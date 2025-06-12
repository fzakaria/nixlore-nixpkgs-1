From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-devtools: update static-files for reproduciblity
Date: Thu, 12 Jun 2025 12:03:53 +0000
Message-ID: <415568.rc2142560346@nixpkgs.nixlore.dev>
In-Reply-To: <415568.rc2142494617@nixpkgs.nixlore.dev>
References: <415568@nixpkgs.nixlore.dev> <415568.rc2142494617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415568#discussion_r2142560346
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/devtools/default.nix b/pkgs/development/libraries/gstreamer/devtools/default.nix
> @@ -35,15 +35,24 @@ stdenv.mkDerivation (finalAttrs: {
>      "dev"
>    ];
>  
> -  src = fetchurl {
> -    url = "https://gstreamer.freedesktop.org/src/gst-devtools/gst-devtools-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-7/M9fcKSuwdKJ4jqiHtigzmP/e+vpJ+30I7+ZlimVkg=";
> +  src = fetchFromGitLab {

I thought it might be needed at the beginning of digging into this, though indeed it turned out not to be. I left it in as it seemed like an improvement anyway - but if you'd prefer me to move it to a separate commit or PR that's fine with me.
