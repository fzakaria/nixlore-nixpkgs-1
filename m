From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] gotop: remove obsolete `TARGET_OS_*` workaround
Date: Mon, 06 Jan 2025 00:50:45 +0000
Message-ID: <371310.patch.110cca6232e1@nixpkgs.nixlore.dev>
In-Reply-To: <371310@nixpkgs.nixlore.dev>
References: <371310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371310/commits/110cca6232e13741bcf3e2f65faa14c11697225b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/gotop/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/system/gotop/default.nix b/pkgs/tools/system/gotop/default.nix
index 0adbb2c4faf9..3c220cf9fd05 100644
--- a/pkgs/tools/system/gotop/default.nix
+++ b/pkgs/tools/system/gotop/default.nix
@@ -32,9 +32,6 @@ buildGoModule rec {
     "-X main.Version=v${version}"
   ];
 
-  # prevent `error: 'TARGET_OS_MAC' is not defined`
-  env.CGO_CFLAGS = "-Wno-undef-prefix";
-
   nativeBuildInputs = [ installShellFiles ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ IOKit ];
