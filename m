From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyjj: fix build
Date: Sun, 06 Oct 2024 06:16:13 +0000
Message-ID: <346801.patch.2665dd91d561@nixpkgs.nixlore.dev>
In-Reply-To: <346801@nixpkgs.nixlore.dev>
References: <346801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346801/commits/2665dd91d561700c9893729beb14da8d49f3b6d7
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyjj/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/la/lazyjj/package.nix b/pkgs/by-name/la/lazyjj/package.nix
index 7db0709d47b0..611de0ed4ec6 100644
--- a/pkgs/by-name/la/lazyjj/package.nix
+++ b/pkgs/by-name/la/lazyjj/package.nix
@@ -6,6 +6,7 @@
   rustPlatform,
   testers,
   lazyjj,
+  fetchpatch,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "lazyjj";
@@ -25,6 +26,15 @@ rustPlatform.buildRustPackage rec {
       --prefix PATH : ${lib.makeBinPath [ jujutsu ]}
   '';
 
+  patches = [
+    # https://github.com/Cretezy/lazyjj/pull/61
+    (fetchpatch {
+      name = "adapt_test_traces_to_jj_0.22.0.patch";
+      url = "https://github.com/Cretezy/lazyjj/commit/d5e949fb0e62bc93969c27011963582e12bbe3f6.patch";
+      hash = "sha256-u+IMLW4iZxMmpa+dwggMfQ4E7ygc0T4I6lvzBcPJT3s=";
+    })
+  ];
+
   nativeBuildInputs = [ makeWrapper ];
 
   nativeCheckInputs = [ jujutsu ];
