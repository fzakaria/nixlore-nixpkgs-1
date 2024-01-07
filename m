From: "dan-smetana" <dan-smetana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: Gnome Session Crash
Date: Sun, 07 Jan 2024 10:24:41 +0000
Message-ID: <273148.c1880017356@nixpkgs.nixlore.dev>
In-Reply-To: <273148@nixpkgs.nixlore.dev>
References: <273148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273148#issuecomment-1880017356
X-GitHub-Login: dan-smetana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix this by adding the patch as an overlay:

```nix
  nixpkgs.overlays = [
    (final: prev: {
      gnome = prev.gnome.overrideScope' (gfinal: gprev: {
        mutter = prev.gnome.mutter.overrideAttrs
          (old: { patches = old.patches or [ ] ++ [ ./mutter-patch.patch ]; });
      });
    })
  ];
```

mutter-patch.patch:
```patch
diff --git a/src/backends/x11/meta-monitor-manager-xrandr.c b/src/backends/x11/meta-monitor-manager-xrandr.c
index 128a34b9f..97ba112e8 100644
--- a/src/backends/x11/meta-monitor-manager-xrandr.c
+++ b/src/backends/x11/meta-monitor-manager-xrandr.c
@@ -770,9 +770,11 @@ meta_monitor_manager_xrandr_tiled_monitor_added (MetaMonitorManager *manager,
       xrandr_monitor_info->outputs[i] = meta_output_get_id (output);
     }
 
+  mtk_x11_error_trap_push (manager_xrandr->xdisplay);
   XRRSetMonitor (manager_xrandr->xdisplay,
                  DefaultRootWindow (manager_xrandr->xdisplay),
                  xrandr_monitor_info);
+  mtk_x11_error_trap_pop (manager_xrandr->xdisplay);
   XRRFreeMonitors (xrandr_monitor_info);
 }
 
```

Looks like it is [included](https://gitlab.gnome.org/GNOME/mutter/-/commit/07e07040dfb4f515a68bf58250f22609d5d9c097) in 45.3 so once Nix updates to that version this should be no longer needed.
