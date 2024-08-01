From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gradle: don't depend on bubblewrap if unused
Date: Thu, 01 Aug 2024 00:15:10 +0000
Message-ID: <331397.patch.da54e0556f9d@nixpkgs.nixlore.dev>
In-Reply-To: <331397@nixpkgs.nixlore.dev>
References: <331397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331397/commits/da54e0556f9d1561f517a0f3c832a5c6f13e7e3a
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/build-managers/gradle/update-deps.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
index 5d6222fb11c4..0b19a17429bd 100644
--- a/pkgs/development/tools/build-managers/gradle/update-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/update-deps.nix
@@ -52,10 +52,10 @@ writeTextFile {
   text = ''
     #!${runtimeShell}
     set -eo pipefail
-    export PATH="${lib.makeBinPath [
-      bubblewrap coreutils curl jq mitm-cache openssl
+    export PATH="${lib.makeBinPath ([
+      coreutils curl jq mitm-cache openssl
       procps python3.pkgs.ephemeral-port-reserve
-    ]}:$PATH"
+    ] ++ lib.optional useBwrap bubblewrap)}:$PATH"
     outPath="${
       # if this is an absolute path in nix store, use path relative to the store path
       if lib.hasPrefix "${builtins.storeDir}/" (toString data)
