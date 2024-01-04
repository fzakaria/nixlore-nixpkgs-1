From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: fix build on darwin
Date: Thu, 04 Jan 2024 17:39:48 +0000
Message-ID: <278737.patch.513783f090f4@nixpkgs.nixlore.dev>
In-Reply-To: <278737@nixpkgs.nixlore.dev>
References: <278737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278737/commits/513783f090f465bd1718636f395db994d6e4729a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 0ea47dd7e17c..d3efe87c3e2c 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -115,7 +115,10 @@ self = stdenv.mkDerivation {
     boost
     brotli
     bzip2
-    curl
+    # ran test tests/fetchurl.sh... [FAIL]
+    (curl.overrideAttrs {
+      patches = [ ];
+    })
     editline
     libsodium
     openssl
