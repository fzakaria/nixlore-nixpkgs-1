From: "Martin Wimpress" <martin@wimpress.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: add missing ffmpeg
Date: Mon, 19 May 2025 11:19:52 +0000
Message-ID: <408685.patch.bae1f36e8928@nixpkgs.nixlore.dev>
In-Reply-To: <408685@nixpkgs.nixlore.dev>
References: <408685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408685/commits/bae1f36e8928ec6569d7a5c572cd3e97ceb7083f
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-webui/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index cec370f058bd..6358e9db90fb 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -5,6 +5,7 @@
   python312,
   nixosTests,
   fetchurl,
+  ffmpeg-headless,
 }:
 let
   pname = "open-webui";
@@ -39,6 +40,10 @@ let
         --replace-fail "npm run pyodide:fetch && vite build" "vite build"
     '';
 
+    propagatedBuildInputs = [
+      ffmpeg-headless
+    ];
+
     env.CYPRESS_INSTALL_BINARY = "0"; # disallow cypress from downloading binaries in sandbox
     env.ONNXRUNTIME_NODE_INSTALL_CUDA = "skip";
     env.NODE_OPTIONS = "--max-old-space-size=8192";
