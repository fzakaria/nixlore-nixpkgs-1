From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notmuch: fix build with emacs30
Date: Mon, 03 Mar 2025 14:20:38 +0000
Message-ID: <386738.patch.70d23ab6672b@nixpkgs.nixlore.dev>
In-Reply-To: <386738@nixpkgs.nixlore.dev>
References: <386738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386738/commits/70d23ab6672b2146ba6da33a790445cd8fa4d6f5
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/notmuch/default.nix           | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 90c0c98b400a..b46ba1ecdf27 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -1,4 +1,5 @@
 {
+  fetchpatch,
   fetchurl,
   lib,
   stdenv,
@@ -67,6 +68,14 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional withRuby ruby
     ++ lib.optional withSfsexp sfsexp;
 
+  patches = [
+    (fetchpatch {
+      name = "add-workaround-for-Emacs-30-pp-changes.patch";
+      url = "https://git.notmuchmail.org/git?p=notmuch;a=patch;h=e3d4721b1ba4836c7646e057b50123fe994652eb";
+      hash = "sha256-phfNSOlTajTmaf+DjtdmBAWSm+2tUbrQEChInUlwn5k=";
+    })
+  ];
+
   postPatch =
     ''
       patchShebangs configure test/
