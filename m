From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] showdown: init at 2.1.0
Date: Mon, 13 Nov 2023 01:21:19 +0000
Message-ID: <267127.patch.731aa7f17799@nixpkgs.nixlore.dev>
In-Reply-To: <267127@nixpkgs.nixlore.dev>
References: <267127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267127/commits/731aa7f177991e992a15367fd32cb0a536dfec4b
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/showdown/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/text/showdown/default.nix

diff --git a/pkgs/tools/text/showdown/default.nix b/pkgs/tools/text/showdown/default.nix
new file mode 100644
index 000000000000..48efa767f53a
--- /dev/null
+++ b/pkgs/tools/text/showdown/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildNpmPackage, fetchFromGitHub }:
+
+buildNpmPackage rec {
+  pname = "showdown";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "showdownjs";
+    repo = "showdown";
+    rev = version;
+    hash = "sha256-MTnCKDKrJWoR7xaep+oaWbAAzBEnwiqHaiTsmfhEOXQ=";
+  };
+
+  npmDepsHash = "sha256-xEXygjJVJvfKIoH8DIbELq5vUig5vyboBK5QSV5Zq2M=";
+
+  dontNpmBuild = true;
+
+  meta = with lib; {
+    description = "JavaScript Markdown to HTML converter";
+    homepage = "https://showdownjs.com";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ rhoriguchi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8388ef624c6b..b0f9c087f2ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13181,6 +13181,8 @@ with pkgs;
 
   shout = nodePackages.shout;
 
+  showdown = callPackage ../tools/text/showdown { };
+
   showmethekey = callPackage ../applications/video/showmethekey { };
 
   shrikhand = callPackage ../data/fonts/shrikhand { };
