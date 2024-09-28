From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] input-remapper: correct icon path
Date: Sat, 28 Sep 2024 16:47:57 +0000
Message-ID: <345137.patch.09f924700f9d@nixpkgs.nixlore.dev>
In-Reply-To: <345137@nixpkgs.nixlore.dev>
References: <345137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345137/commits/09f924700f9d94f1981b66b65f19545f55b85087
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/input-remapper/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
index cded6d4b9af4..8431baa1526b 100644
--- a/pkgs/tools/inputmethods/input-remapper/default.nix
+++ b/pkgs/tools/inputmethods/input-remapper/default.nix
@@ -121,6 +121,8 @@ in
       --replace-fail 'RUN+="/bin/input-remapper-control' "RUN+=\"$out/bin/input-remapper-control"
     substituteInPlace data/input-remapper.service \
       --replace-fail 'ExecStart=/usr/bin/input-remapper-service' "ExecStart=$out/bin/input-remapper-service"
+    substituteInPlace data/input-remapper-*.desktop \
+      --replace-fail 'Icon=/usr/share/input-remapper/input-remapper.svg' 'Icon=input-remapper.svg'
 
     install -m644 -D -t $out/share/applications/ data/*.desktop
     install -m644 -D -t $out/share/polkit-1/actions/ data/input-remapper.policy
@@ -128,6 +130,7 @@ in
     install -m644 -D data/input-remapper.service $out/lib/systemd/system/input-remapper.service
     install -m644 -D data/input-remapper.policy $out/share/polkit-1/actions/input-remapper.policy
     install -m644 -D data/inputremapper.Control.conf $out/etc/dbus-1/system.d/inputremapper.Control.conf
+    install -m644 -D data/input-remapper.svg $out/share/icons/hicolor/scalable/apps/input-remapper.svg
     install -m644 -D -t $out/usr/share/input-remapper/ data/*
 
     # Only install input-remapper prefixed binaries, we don't care about deprecated key-mapper ones
