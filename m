From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: fix event preview
Date: Thu, 09 Jan 2025 16:44:34 +0000
Message-ID: <372427.patch.f7930aac32b6@nixpkgs.nixlore.dev>
In-Reply-To: <372427@nixpkgs.nixlore.dev>
References: <372427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372427/commits/f7930aac32b6e9d3f89b667ad9e32dba0f7fb308
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frigate/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 93256c130d21..cd6479686710 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -98,6 +98,9 @@ python.pkgs.buildPythonApplication rec {
     substituteInPlace frigate/test/test_config.py \
       --replace-fail "(MODEL_CACHE_DIR" "('/build/model_cache'" \
       --replace-fail "/config/model_cache" "/build/model_cache"
+
+    substituteInPlace frigate/api/preview.py \
+      --replace-fail "/media/frigate" "/var/lib/frigate"
   '';
 
   dontBuild = true;
