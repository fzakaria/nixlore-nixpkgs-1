From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] v2rayn: add update script
Date: Sat, 18 Jan 2025 19:16:21 +0000
Message-ID: <374868.patch.e24722d51d63@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/e24722d51d63365f422c8338c99c0799550c6684
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2rayn/package.nix | 4 +++-
 pkgs/by-name/v2/v2rayn/update.sh   | 8 ++++++++
 2 files changed, 11 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/by-name/v2/v2rayn/update.sh

diff --git a/pkgs/by-name/v2/v2rayn/package.nix b/pkgs/by-name/v2/v2rayn/package.nix
index e0a13d03aedd..bd740faece70 100644
--- a/pkgs/by-name/v2/v2rayn/package.nix
+++ b/pkgs/by-name/v2/v2rayn/package.nix
@@ -37,7 +37,7 @@ buildDotnetModule rec {
       --replace-fail "/bin/bash" "${bash}/bin/bash"
   '';
 
-  dotnetInstallFlags = [ "-p:PublishReadyToRun=false" ];
+  dotnetBuildFlags = [ "-p:PublishReadyToRun=false" ];
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
 
@@ -104,6 +104,8 @@ buildDotnetModule rec {
     magick "v2rayN/v2rayN.Desktop/Assets/v2rayN.ico[11]" $out/share/pixmaps/v2rayn.png
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "GUI client for Windows and Linux, support Xray core and sing-box-core and others";
     homepage = "https://github.com/2dust/v2rayN";
diff --git a/pkgs/by-name/v2/v2rayn/update.sh b/pkgs/by-name/v2/v2rayn/update.sh
new file mode 100755
index 000000000000..b8356be9f83c
--- /dev/null
+++ b/pkgs/by-name/v2/v2rayn/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix nix-update
+
+set -eou pipefail
+
+nix-update v2rayn
+
+$(nix-build -A v2rayn.fetch-deps)
