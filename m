From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] servo: install desktop entry
Date: Sat, 12 Dec 2026 17:28:31 +0000
Message-ID: <601434.patch.0880c0c60306@nixpkgs.nixlore.dev>
In-Reply-To: <601434@nixpkgs.nixlore.dev>
References: <601434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601434/commits/0880c0c603065657d21cd1eeb2e5fa486945a702
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the upstream desktop entry and the SVG icon. Replace the build path in `Exec` with `servoshell`.

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/se/servo/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 3b5cbddc92a5..b48abb30e0b9 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -187,6 +187,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     );
   };
 
+  postInstall = ''
+    install -Dm644 resources/org.servo.Servo.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/org.servo.Servo.desktop \
+      --replace-fail "Exec=SERVO_SRC_PATH/target/release/servoshell" "Exec=servoshell"
+    install -Dm644 resources/servo.svg -t $out/share/icons/hicolor/scalable/apps
+  '';
+
   # copy resources into `$out` to be used during runtime
   postFixup = ''
     mkdir -p $out/resources
