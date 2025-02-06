From: "Ed" <e2r2fx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fix(expressvpn): daemon not able to modify resolv.conf
Date: Thu, 06 Feb 2025 22:52:12 +0000
Message-ID: <379943.patch.eb9cabe3e455@nixpkgs.nixlore.dev>
In-Reply-To: <379943@nixpkgs.nixlore.dev>
References: <379943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379943/commits/eb9cabe3e455791943677d18b0071c5c3f0ef599
X-GitHub-Login: e2r2fx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expressvpn/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/expressvpn/package.nix b/pkgs/by-name/ex/expressvpn/package.nix
index f97ec3967ee2..3c21e898ee7e 100644
--- a/pkgs/by-name/ex/expressvpn/package.nix
+++ b/pkgs/by-name/ex/expressvpn/package.nix
@@ -49,12 +49,21 @@ let
   };
 
   expressvpndFHS = buildFHSEnv {
-    inherit pname version;
+    # Setting the name makes the wrapper executable available as $out/bin/expressvpnd
+    name = "expressvpnd";
 
     # When connected, it directly creates/deletes resolv.conf to change the DNS entries.
     # Since it's running in an FHS environment, it has no effect on actual resolv.conf.
     # Hence, place a watcher that updates host resolv.conf when FHS resolv.conf changes.
+
+    # Mount the host's resolv.conf to the container's /etc/resolv.conf
     runScript = writeScript "${pname}-wrapper" ''
+      mkdir -p /host/etc
+      [ -e /host/etc/resolv.conf ] || touch /host/etc/resolv.conf
+      mount --bind /etc/resolv.conf /host/etc/resolv.conf
+      mount -o remount,rw /host/etc/resolv.conf
+      trap "umount /host/etc/resolv.conf" EXIT
+
       cp /host/etc/resolv.conf /etc/resolv.conf;
       while inotifywait /etc 2>/dev/null;
       do
