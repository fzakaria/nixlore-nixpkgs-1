From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krdp: backport freerdp3 support to fix build
Date: Thu, 27 Mar 2025 11:02:57 +0000
Message-ID: <393686.patch.4d47b3a8561c@nixpkgs.nixlore.dev>
In-Reply-To: <393686@nixpkgs.nixlore.dev>
References: <393686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393686/commits/4d47b3a8561c1ec9eb7aea9110483d221afbeca1
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/krdp/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/plasma/krdp/default.nix b/pkgs/kde/plasma/krdp/default.nix
index 0ba2cd1c2df6..2fa1c15f53fe 100644
--- a/pkgs/kde/plasma/krdp/default.nix
+++ b/pkgs/kde/plasma/krdp/default.nix
@@ -6,6 +6,7 @@
   pkg-config,
   qtwayland,
   freerdp,
+  fetchpatch,
   wayland,
   wayland-protocols,
 }:
@@ -16,6 +17,11 @@ mkKdeDerivation {
     (replaceVars ./hardcode-openssl-path.patch {
       openssl = lib.getExe openssl;
     })
+    (fetchpatch {
+      # support for freerdp3, can be dropped with krdp 6.4
+      url = "https://invent.kde.org/plasma/krdp/-/merge_requests/69.patch";
+      hash = "sha256-5x9JUbFTw/POxBW8G/BOlo/wtcUjPU9J1V/wba1EI/o=";
+    })
   ];
 
   extraNativeBuildInputs = [ pkg-config ];
