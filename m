From: "John Whitman" <john@s2sq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Marks ib-controller broken.
Date: Thu, 04 Jul 2024 15:30:24 +0000
Message-ID: <324591.patch.e01d0a12fac0@nixpkgs.nixlore.dev>
In-Reply-To: <324591@nixpkgs.nixlore.dev>
References: <324591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324591/commits/e01d0a12fac09b776e9555d04052e2466e6dc5ac
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md  | 1 +
 pkgs/applications/office/ib/controller/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 51b816d90183..905b33c348f2 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -101,6 +101,7 @@
 
 - Legacy package `ib-tws` can no longer connect to Interactive Brokers, so has
   been marked as broken (ref [#40784](https://github.com/NixOS/nixpkgs/issues/40784)).
+  The accompanying `ib-controller` has also been marked broken.
 
 - `androidndkPkgs` has been updated to `androidndkPkgs_26`.
 
diff --git a/pkgs/applications/office/ib/controller/default.nix b/pkgs/applications/office/ib/controller/default.nix
index 6df00fc174ed..93a6201b490c 100644
--- a/pkgs/applications/office/ib/controller/default.nix
+++ b/pkgs/applications/office/ib/controller/default.nix
@@ -155,6 +155,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Automation Controller for the Trader Work Station of Interactive Brokers";
+    broken = true;
     homepage = "https://github.com/ib-controller/ib-controller";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.gpl3;
