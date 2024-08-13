From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ceph 18.2.4 broken with cryptsetup/dmcrypt
Date: Tue, 13 Aug 2024 05:11:06 +0000
Message-ID: <334227.c2285351875@nixpkgs.nixlore.dev>
In-Reply-To: <334227@nixpkgs.nixlore.dev>
References: <334227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334227#issuecomment-2285351875
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Grafana graphs from the prometheus metrics of Ceph showing the version numbers going from 18.2.1 to 18.2.4](https://github.com/user-attachments/assets/c5b4a8b2-03e5-4ec5-8aaa-0d5d54320c25)

```diff
diff --git a/config/host/haskell.home.bsocat.net/ceph.nix b/config/host/haskell.home.bsocat.net/ceph.nix
index 2106139..f860060 100644
--- a/config/host/haskell.home.bsocat.net/ceph.nix
+++ b/config/host/haskell.home.bsocat.net/ceph.nix
@@ -99,6 +99,43 @@
             builtins.listToAttrs
           ];

+      nixpkgs.overlays = lib.mkAfter
+      [
+        (final: prev: let
+          new_patches = [
+            # Fixes mgr not being able to import `packaging` due to autotools >= 70.
+            # Remove once https://github.com/ceph/ceph/pull/58624 is merged, see
+            # https://github.com/NixOS/nixpkgs/pull/330226#issuecomment-2268421031
+            (final.fetchpatch {
+              url = "https://github.com/ceph/ceph/commit/8da2d857fa8fdfedd7aad0ca90e1780a3ed085c9.patch";
+              name = "ceph-mgr-python-fix-packaging-import.patch";
+              hash = "sha256-3Yl1X6UfTf0XCXJxgRnM/Js9sz8tS+hsqViY6gDExoI=";
+            })
+
+            # Fixes cryptesetup version parsing regex, see
+            # * https://github.com/NixOS/nixpkgs/issues/334227
+            # * https://www.mail-archive.com/ceph-users@ceph.io/msg26309.html
+            # * https://github.com/ceph/ceph/pull/58997
+            # Remove once we're on the next version of Ceph 18, when this should be in:
+            # https://github.com/ceph/ceph/pull/58997
+            (final.fetchpatch {
+              url = "https://github.com/ceph/ceph/commit/6ae874902b63652fa199563b6e7950cd75151304.patch";
+              name = "ceph-reef-ceph-volume-fix-set_dmcrypt_no_workqueue.patch";
+              hash = "sha256-r+7hcCz2WF/rJfgKwTatKY9unJlE8Uw3fmOyaY5jVH0=";
+            })
+            (final.fetchpatch {
+              url = "https://github.com/ceph/ceph/commit/607eb34b2c278566c386efcbf3018629cf08ccfd.patch";
+              name = "ceph-reef-ceph-volume-fix-set_dmcrypt_no_workqueue-regex.patch";
+              hash = "sha256-q28Q7OIyFoMyMBCPXGA+AdNqp+9/6J/XwD4ODjx+JXY=";
+            })
+          ];
+        in
+          {
+            ceph = prev.ceph.overrideAttrs ({ patches ? [], ... }: { patches = patches ++ new_patches; });
+          }
+        )
+      ];
+
       benaryorg.prometheus.client.mocks.ceph =
       {
         port = 9283;
```

Looks like everything works with those three patches!
