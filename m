From: "Perry Kundert" <perry@dominionrnd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmsquic: Fix build on Darwin
Date: Tue, 13 May 2025 21:24:52 +0000
Message-ID: <406867.patch.820c2ba79196@nixpkgs.nixlore.dev>
In-Reply-To: <406867@nixpkgs.nixlore.dev>
References: <406867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406867/commits/820c2ba79196523a04aafbe76a3bad520a191cce
X-GitHub-Login: pjkundert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmsquic/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libmsquic/package.nix b/pkgs/by-name/li/libmsquic/package.nix
index 4a50af07996c..aadf93bacc88 100644
--- a/pkgs/by-name/li/libmsquic/package.nix
+++ b/pkgs/by-name/li/libmsquic/package.nix
@@ -26,10 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ];
 
-  buildInputs = [
-    lttng-tools
-    libatomic_ops
-  ];
+  buildInputs =
+    [
+      libatomic_ops
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      lttng-tools
+    ];
 
   postUnpack = ''
     for f in "$(find . -type f -name "*.pl")"; do
