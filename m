From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: set enableParallelChecking = false
Date: Wed, 06 Dec 2023 09:02:40 +0000
Message-ID: <272438.patch.5dee416dc55b@nixpkgs.nixlore.dev>
In-Reply-To: <272438@nixpkgs.nixlore.dev>
References: <272438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272438/commits/5dee416dc55b7d52b77fb45041883abed63c86e9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests/gc-auto.sh.test and others fail nondeterministically.  This is
extremely frustrating for doing development on `staging` where every
PR has to rebuild `nix`.
---
 pkgs/tools/package-management/nix/common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index d61384ec1055..3aa3dfc37438 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -224,6 +224,9 @@ self = stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
+  # Nondeterministic failure of tests/gc-auto.sh.test and others.
+  enableParallelChecking = false;
+
   passthru = {
     inherit aws-sdk-cpp boehmgc;
 
