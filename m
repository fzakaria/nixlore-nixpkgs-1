From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: fix event preview
Date: Tue, 14 Jan 2025 03:50:19 +0000
Message-ID: <373614.patch.fc2f75989204@nixpkgs.nixlore.dev>
In-Reply-To: <373614@nixpkgs.nixlore.dev>
References: <373614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373614/commits/fc2f7598920456a27360942a32200afac2933463
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f7930aac32b6e9d3f89b667ad9e32dba0f7fb308)
---
 pkgs/by-name/fr/frigate/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 924efe720d28..b6f30241eec7 100644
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
