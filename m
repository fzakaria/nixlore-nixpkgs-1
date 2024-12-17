From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viper4linux-gui,libviperfx,viper4linux,gst_all_1.gst-plugins-viperfx: drop
Date: Tue, 17 Dec 2024 03:50:44 +0000
Message-ID: <365561.rc1887857704@nixpkgs.nixlore.dev>
In-Reply-To: <365561.patch.d7bed6ff2c45@nixpkgs.nixlore.dev>
References: <365561@nixpkgs.nixlore.dev> <365561.patch.d7bed6ff2c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365561#discussion_r1887857704
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
> @@ -47,7 +47,7 @@
>  
>    gst-plugins-ugly = callPackage ./ugly { inherit CoreFoundation DiskArbitration IOKit; };
>  
> -  gst-plugins-viperfx = callPackage ./viperfx { };
> +  gst-plugins-viperfx = throw "'gst_all_1.gst-plugins-viperfx' was removed as it is broken and not maintained upstream"; # Added 2024-12-16

Should respect `config.allowAliases`， we can refer to gnome's approach:

https://github.com/NixOS/nixpkgs/blob/948a31b4b765c01f485c05bdeb12b2197f440d5a/pkgs/desktops/gnome/default.nix#L24-L26
