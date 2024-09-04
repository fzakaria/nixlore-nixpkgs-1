From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgrapheme: fix cross compilation
Date: Wed, 04 Sep 2024 15:29:11 +0000
Message-ID: <339568.patch.5fc29fc1bb21@nixpkgs.nixlore.dev>
In-Reply-To: <339568@nixpkgs.nixlore.dev>
References: <339568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339568/commits/5fc29fc1bb21443842fa5397a03c409c678db0b0
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgrapheme/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libgrapheme/package.nix b/pkgs/by-name/li/libgrapheme/package.nix
index 1aaed5f1a604..44883d17d0c6 100644
--- a/pkgs/by-name/li/libgrapheme/package.nix
+++ b/pkgs/by-name/li/libgrapheme/package.nix
@@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-pou93edr1Vul1kEWzl5CoT3wRcgcCFLemrYIlqoUMSU=";
   };
 
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail "uname" "echo ${stdenv.hostPlatform.uname.system}"
+  '';
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   makeFlags = [ "AR:=$(AR)" "CC:=$(CC)" "RANLIB:=$(RANLIB)" "BUILD_CC=$(CC_FOR_BUILD)" ];
