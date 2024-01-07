From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fhs-bubblewrap: provide session dbus in privateTmp
Date: Sun, 07 Jan 2024 22:15:33 +0000
Message-ID: <279464.patch.c36e9a8130da@nixpkgs.nixlore.dev>
In-Reply-To: <279464@nixpkgs.nixlore.dev>
References: <279464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279464/commits/c36e9a8130dacc00d1fb0c1c1a07334c4c6fe5e5
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhsenv-bubblewrap/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index e13288371b5d..5ea252e2d480 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -191,7 +191,13 @@ let
     # sddm places XAUTHORITY in /tmp
     if [[ "$XAUTHORITY" == /tmp/* ]]; then
       x11_args+=(--ro-bind-try "$XAUTHORITY" "$XAUTHORITY")
-    fi''}
+    fi
+    # dbus session connectivity requires socket files in /tmp
+    if [[ "$DBUS_SESSION_BUS_ADDRESS" =~ unix:path=([^,]*) ]]; then
+      dbusSocket="''${BASH_REMATCH[1]}"
+      x11_args+=(--ro-bind-try "$dbusSocket" "$dbusSocket")
+    fi
+    ''}
 
     cmd=(
       ${bubblewrap}/bin/bwrap
