From: "Max Hille" <mh@lambdasoup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] provide dbus session to FHS privateTmp
Date: Thu, 04 Jan 2024 13:25:00 +0000
Message-ID: <278696.patch.d35fdf58e64f@nixpkgs.nixlore.dev>
In-Reply-To: <278696@nixpkgs.nixlore.dev>
References: <278696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278696/commits/d35fdf58e64fbc700055734b500eb3ff00df81c0
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhsenv-bubblewrap/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index e13288371b5d..b1150c3b1c2b 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -191,7 +191,12 @@ let
     # sddm places XAUTHORITY in /tmp
     if [[ "$XAUTHORITY" == /tmp/* ]]; then
       x11_args+=(--ro-bind-try "$XAUTHORITY" "$XAUTHORITY")
-    fi''}
+    fi
+
+    # provide DBUS from host env
+    for dbus in /tmp/dbus-*; do
+        auto_mounts+=(--bind "$dbus" "$dbus")
+    done''}
 
     cmd=(
       ${bubblewrap}/bin/bwrap
