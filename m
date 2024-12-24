From: "Ben Pye" <ben@curlybracket.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-gpu-tools: 1.29 -> 1.30
Date: Tue, 24 Dec 2024 05:05:09 +0000
Message-ID: <367805.patch.4780e19ce0c2@nixpkgs.nixlore.dev>
In-Reply-To: <367805@nixpkgs.nixlore.dev>
References: <367805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367805/commits/4780e19ce0c2e4980ec50c78d0f531dd25f4384a
X-GitHub-Login: benpye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-gpu-tools/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/in/intel-gpu-tools/package.nix b/pkgs/by-name/in/intel-gpu-tools/package.nix
index 5bcc2385682d..76a5680c7e7f 100644
--- a/pkgs/by-name/in/intel-gpu-tools/package.nix
+++ b/pkgs/by-name/in/intel-gpu-tools/package.nix
@@ -44,24 +44,16 @@
 
 stdenv.mkDerivation rec {
   pname = "intel-gpu-tools";
-  version = "1.29";
+  version = "1.30";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "drm";
     repo = "igt-gpu-tools";
     rev = "refs/tags/v${version}";
-    hash = "sha256-t6DeFmIgTomMNwE53n5JicnvuCd/QfpNYWCdwPwc30E=";
+    hash = "sha256-lZNDDWfySz7etxzN/28bo9qDE8SxK2vPAAOR3hxSoWY=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "basename.patch";
-      url = "https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/604dec781ef283885f65968358bd9ae88c5193c3.patch";
-      hash = "sha256-zU6U9uuTDvuADVYmT9sMYA85Xgtvqgy378LvWFDVEJw=";
-    })
-  ];
-
   nativeBuildInputs = [
     bison
     docbook_xsl
