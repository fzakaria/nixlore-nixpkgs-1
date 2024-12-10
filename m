From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify-cli-linux: 1.8.2 -> 1.9.0
Date: Tue, 10 Dec 2024 17:05:36 +0000
Message-ID: <363986.patch.fa60a43a418a@nixpkgs.nixlore.dev>
In-Reply-To: <363986@nixpkgs.nixlore.dev>
References: <363986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363986/commits/fa60a43a418a8d78568f93d296bca87617b4cd77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-cli-linux/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spotify-cli-linux/package.nix b/pkgs/by-name/sp/spotify-cli-linux/package.nix
index 944fa4dd3ee0..9697bd5f6577 100644
--- a/pkgs/by-name/sp/spotify-cli-linux/package.nix
+++ b/pkgs/by-name/sp/spotify-cli-linux/package.nix
@@ -1,20 +1,22 @@
 { lib, python3Packages, fetchPypi, dbus }:
 python3Packages.buildPythonApplication rec {
   pname = "spotify-cli-linux";
-  version = "1.8.2";
+  version = "1.9.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XJMkiQR1FoeIPfAuJT22kfYJdc/ABuxExELh0EEev8k=";
+    hash = "sha256-YW9HLcy50d44TRUEEkWAd92Gr2sTpRiu/w/bhF+LdBM=";
   };
 
   preBuild = ''
     substituteInPlace spotifycli/spotifycli.py \
-      --replace dbus-send ${dbus}/bin/dbus-send
+      --replace-fail dbus-send ${dbus}/bin/dbus-send
   '';
 
   disabled = !python3Packages.isPy3k;
-  propagatedBuildInputs = with python3Packages; [ lyricwikia dbus-python ];
+  build-system = with python3Packages; [ setuptools ];
+  propagatedBuildInputs = with python3Packages; [ lyricwikia jeepney ];
 
   # upstream has no code tests, but uses its "tests" for linting and formatting checks
   doCheck = false;
