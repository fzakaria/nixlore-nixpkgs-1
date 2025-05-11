From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] svt-av1-psy: limit x86_64-specific dependencies
Date: Sun, 11 May 2025 22:27:33 +0000
Message-ID: <406281.patch.f79cccc9b08b@nixpkgs.nixlore.dev>
In-Reply-To: <406281@nixpkgs.nixlore.dev>
References: <406281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406281/commits/f79cccc9b08baf7cf534f04861f1eac342654132
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream SVT-AV1 deprecated the USE_EXTERNAL_CPUINFO option and replaced
it with USE_CPUINFO, which defaults to AUTO [1]. SVT-AV1 will use only
use the bundled version of cpuinfo if it cannot find the system version.
The use of cpuinfo was also disabled for aarch64 [2], so limit its use
to x86_64.

[1]: https://gitlab.com/AOMediaCodec/SVT-AV1/-/commit/54ac9322e79508e6ef3474d77f8e32e4ca49b923
[2]: https://gitlab.com/AOMediaCodec/SVT-AV1/-/commit/ec699561b51f3204e2df6d4c2578eea1f7bd52be
---
 pkgs/by-name/sv/svt-av1-psy/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1-psy/package.nix b/pkgs/by-name/sv/svt-av1-psy/package.nix
index 5899447165d2..372aaad8adfc 100644
--- a/pkgs/by-name/sv/svt-av1-psy/package.nix
+++ b/pkgs/by-name/sv/svt-av1-psy/package.nix
@@ -32,21 +32,26 @@ stdenv.mkDerivation (finalAttrs: {
         )
       )
       {
-        USE_EXTERNAL_CPUINFO = true;
         LIBDOVI_FOUND = true;
         LIBHDR10PLUS_RS_FOUND = true;
       };
 
-  nativeBuildInputs = [
-    cmake
-    nasm
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+      nasm
+    ];
 
-  buildInputs = [
-    cpuinfo
-    libdovi
-    hdr10plus
-  ];
+  buildInputs =
+    [
+      libdovi
+      hdr10plus
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+      cpuinfo
+    ];
 
   passthru.updateScript = unstableGitUpdater {
     branch = "master";
