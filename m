From: "scribam" <scribam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flycast : 2.3.2 -> 2.4
Date: Sun, 08 Dec 2024 10:48:03 +0000
Message-ID: <363153.patch.8da333068dcc@nixpkgs.nixlore.dev>
In-Reply-To: <363153@nixpkgs.nixlore.dev>
References: <363153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363153/commits/8da333068dcc493018f78f936390cae381ebd1ef
X-GitHub-Login: scribam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flycast/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fl/flycast/package.nix b/pkgs/by-name/fl/flycast/package.nix
index 18406054b280..5792c3a97c3e 100644
--- a/pkgs/by-name/fl/flycast/package.nix
+++ b/pkgs/by-name/fl/flycast/package.nix
@@ -18,24 +18,16 @@
 
 stdenv.mkDerivation rec {
   pname = "flycast";
-  version = "2.3.2";
+  version = "2.4";
 
   src = fetchFromGitHub {
     owner = "flyinghead";
     repo = "flycast";
     rev = "v${version}";
-    hash = "sha256-YFLSUaEikwLPglHh3t8sHiKHRn5cchKzzkJlZDdgVsU=";
+    hash = "sha256-1Rso7/S95+8KPoKa+3oFPJBWE+YGw4Qqo3Hn+crxNio=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # miniupnp: add support for api version 18
-    (fetchpatch2 {
-      url = "https://github.com/flyinghead/flycast/commit/71982eda7a038e24942921e558845103b6c12326.patch?full_index=1";
-      hash = "sha256-5fFCgX7MfCqW7zxXJuHt9js+VTZZKEQHRYuWh7MTKzI=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
