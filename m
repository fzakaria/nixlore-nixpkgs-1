From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viper4linux-gui,libviperfx,viper4linux,gst_all_1.gst-plugins-viperfx: drop
Date: Tue, 17 Dec 2024 05:05:12 +0000
Message-ID: <365561.rc1887901622@nixpkgs.nixlore.dev>
In-Reply-To: <365561.rc1887857704@nixpkgs.nixlore.dev>
References: <365561@nixpkgs.nixlore.dev> <365561.rc1887857704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365561#discussion_r1887901622
X-GitHub-Login: paparodeo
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

hmm. I updated it but thinking perhaps should just remove the alias all together as it makes it impossible to build the attributes set. eg:

```
$ nix-build -A gst_all_1
error: 'gst_all_1.gst-plugins-viperfx' was removed as it is broken and not maintained upstream
```

which seems somewhat undesirable tho perhaps it doesn't really matter.
