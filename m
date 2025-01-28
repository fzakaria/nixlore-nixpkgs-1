From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] perf: don't apply dmesg patch on 6.13, remove 6.10 patches
Date: Tue, 28 Jan 2025 17:05:00 +0000
Message-ID: <377592.patch.995a3923185d@nixpkgs.nixlore.dev>
In-Reply-To: <377592@nixpkgs.nixlore.dev>
References: <377592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377592/commits/995a3923185db2aeabb8237db07f6620e75e1a13
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e4d3693cd8784f4eccee167a6d2722cec2c1f519)
---
 .../os-specific/linux/kernel/perf/default.nix | 23 ++++---------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
index b947a2650f2d..c74aa7f4285a 100644
--- a/pkgs/os-specific/linux/kernel/perf/default.nix
+++ b/pkgs/os-specific/linux/kernel/perf/default.nix
@@ -61,24 +61,11 @@ stdenv.mkDerivation {
   inherit (kernel) version src;
 
   patches =
-    lib.optionals (lib.versionAtLeast kernel.version "5.10") [
-      # fix wrong path to dmesg
-      ./fix-dmesg-path.diff
-    ]
-    ++ lib.optionals (lib.versions.majorMinor kernel.version == "6.10") [
-      (fetchpatch {
-        url = "https://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools-next.git/patch/?id=0f0e1f44569061e3dc590cd0b8cb74d8fd53706b";
-        hash = "sha256-9u/zhbsDgwOr4T4k9td/WJYRuSHIfbtfS+oNx8nbOlM=";
-      })
-      (fetchpatch {
-        url = "https://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools-next.git/patch/?id=366e17409f1f17ad872259ce4a4f8a92beb4c4ee";
-        hash = "sha256-NZK1u40qvMwWcgkgJPGpEax2eMo9xHrCQxSYYOK0rbo=";
-      })
-      (fetchpatch {
-        url = "https://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools-next.git/patch/?id=1d302f626c2a23e4fd05bb810eff300e8f2174fd";
-        hash = "sha256-KhCmof8LkyTcBBpfMEtolL3m3kmC5rukKzQvufVKCdI=";
-      })
-    ];
+    lib.optionals (lib.versionAtLeast kernel.version "5.10" && lib.versionOlder kernel.version "6.13")
+      [
+        # fix wrong path to dmesg
+        ./fix-dmesg-path.diff
+      ];
 
   postPatch =
     ''
