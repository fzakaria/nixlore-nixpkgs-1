From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cosmic-comp: add updateScript
Date: Fri, 21 Mar 2025 09:28:27 +0000
Message-ID: <391787.patch.4485ce7a2413@nixpkgs.nixlore.dev>
In-Reply-To: <391787@nixpkgs.nixlore.dev>
References: <391787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391787/commits/4485ce7a241391d124c0d75c1bb44d91ea99bae1
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-comp/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
index 3859c74bb47c..7a7d68e2e963 100644
--- a/pkgs/by-name/co/cosmic-comp/package.nix
+++ b/pkgs/by-name/co/cosmic-comp/package.nix
@@ -11,8 +11,9 @@
   pixman,
   seatd,
   udev,
-  xwayland,
   systemd,
+  xwayland,
+  nix-update-script,
 
   useXWayland ? true,
   useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
@@ -62,6 +63,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libcosmicAppWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ xwayland ]})
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "unstable"
+      "--version-regex"
+      "epoch-(.*)"
+    ];
+  };
+
   meta = {
     homepage = "https://github.com/pop-os/cosmic-comp";
     description = "Compositor for the COSMIC Desktop Environment";
