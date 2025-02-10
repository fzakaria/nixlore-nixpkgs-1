From: "Oleg Rekutin" <github@36hz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Restore version check on Linux
Date: Mon, 10 Feb 2025 06:51:51 +0000
Message-ID: <380827.patch.57482bbea6b3@nixpkgs.nixlore.dev>
In-Reply-To: <380827@nixpkgs.nixlore.dev>
References: <380827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380827/commits/57482bbea6b3a75e119789761b165e1e91eed7fd
X-GitHub-Login: astral303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set a MALLOC_CONF environment variable to bypass the new tcmalloc using per-cpu caches. This will avoid making the problematic /sys read.
---
 pkgs/by-name/mo/mongodb-ce/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-ce/package.nix b/pkgs/by-name/mo/mongodb-ce/package.nix
index 1e9e4d04739d..c29879d16b59 100644
--- a/pkgs/by-name/mo/mongodb-ce/package.nix
+++ b/pkgs/by-name/mo/mongodb-ce/package.nix
@@ -66,11 +66,15 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/mongod";
   versionCheckProgramArg = [ "--version" ];
-  # Only enable the version install check on darwin.
+
   # On Linux, this would fail as mongod relies on tcmalloc, which
   # requires access to `/sys/devices/system/cpu/possible`.
   # See https://github.com/NixOS/nixpkgs/issues/377016
-  doInstallCheck = stdenv.hostPlatform.isDarwin;
+
+  # This workaround allows us to run the version check on Linux 
+  # with MongoDB 8+ and the new tcmalloc. This will be set as an
+  # environment variable at build time.
+  MALLOC_CONF = "percpu_arena:disabled";
 
   passthru = {
 
