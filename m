From: "peigongdsd" <51317171+peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Update default.nix
Date: Thu, 13 Jun 2024 21:14:17 +0000
Message-ID: <319654.patch.6f61ebb097f1@nixpkgs.nixlore.dev>
In-Reply-To: <319654@nixpkgs.nixlore.dev>
References: <319654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319654/commits/6f61ebb097f184d3f3a2e46644501afc294094d3
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/kvmtool/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
index ddcc24f3557d..80e74e7d205b 100644
--- a/pkgs/applications/virtualization/kvmtool/default.nix
+++ b/pkgs/applications/virtualization/kvmtool/default.nix
@@ -2,11 +2,12 @@
 
 stdenv.mkDerivation {
   pname = "kvmtool";
-  version = "unstable-2023-07-12";
+  version = "unstable-2024-06-14";
 
-  src = fetchzip {
-    url = "https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git/snapshot/kvmtool-106e2ea7756d980454d68631b87d5e25ba4e4881.tar.gz";
-    hash = "sha256-wpc5DfHnui0lBVH4uOq6a7pXVUZStjNLRvauu6QpRvE=";
+  src = fetchGit {
+    url = "https://github.com/kvmtool/kvmtool.git";
+    ref = "master";
+    rev = "da4cfc3e540341b84c4bbad705b5a15865bc1f80";
   };
 
   patches = [ ./strlcpy-glibc-2.38-fix.patch ];
