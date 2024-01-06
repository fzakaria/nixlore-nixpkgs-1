From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: cherry-pick fix for gcc13 ICE on powerpc64
Date: Sat, 06 Jan 2024 18:52:02 +0000
Message-ID: <279216.patch.11c147aa1aeb@nixpkgs.nixlore.dev>
In-Reply-To: <279216@nixpkgs.nixlore.dev>
References: <279216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279216/commits/11c147aa1aeb1213cea09a82e945fe2dab773e40
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest openssh version-bump will fail to build on powerpc64 when
using gcc13 (which is in currently nixpkgs staging).  This commit
cherry-picks a merged-upstream fix for the issue.
---
 pkgs/tools/networking/openssh/common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 5bae2050fbfc..a4e6706f32ac 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -13,6 +13,7 @@
 # package without splicing See: https://github.com/NixOS/nixpkgs/pull/107606
 , pkgs
 , fetchurl
+, fetchpatch
 , autoreconfHook
 , zlib
 , openssl
@@ -46,6 +47,13 @@ stdenv.mkDerivation {
 
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
     ./dont_create_privsep_path.patch
+
+    # merged upstream; drop on next version bump
+    (fetchpatch {
+      name = "workaround-for-gcc13-regression-on-ppc64";
+      url = "https://github.com/openssh/openssh-portable/commit/1036d77b34a5fa15e56f516b81b9928006848cbd.patch";
+      hash = "sha256-axIOxEMJVo0mBP1osAO4M0zsJERK+zhL5UYKiAs6IEc=";
+    })
   ] ++ extraPatches;
 
   postPatch =
