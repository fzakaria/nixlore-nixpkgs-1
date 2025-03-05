From: "34j" <34j.github@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firealpaca: init at 2.12.0
Date: Wed, 05 Mar 2025 04:06:25 +0000
Message-ID: <387168.patch.7e0cfab172d6@nixpkgs.nixlore.dev>
In-Reply-To: <387168@nixpkgs.nixlore.dev>
References: <387168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387168/commits/7e0cfab172d6378cf063ee69fe0f99b9f17946d7
X-GitHub-Login: 34j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  5 +++++
 pkgs/by-name/fi/firealpaca/package.nix | 21 +++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/fi/firealpaca/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c194a5629ee8..bbb7c504b7bc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -192,6 +192,11 @@
     github = "2gn";
     githubId = 101851090;
   };
+  _34j = {
+    name = "34j";
+    github = "34j";
+    githubId = 55338215;
+  };
   _360ied = {
     name = "Brian Zhu";
     email = "therealbarryplayer@gmail.com";
diff --git a/pkgs/by-name/fi/firealpaca/package.nix b/pkgs/by-name/fi/firealpaca/package.nix
new file mode 100644
index 000000000000..c7d810f921b9
--- /dev/null
+++ b/pkgs/by-name/fi/firealpaca/package.nix
@@ -0,0 +1,21 @@
+{ appimageTools, fetchurl, lib }:
+let
+  pname = "firealpaca";
+  version = "2.12.0";
+  src = fetchurl {
+    url = "https://firealpaca.com/download/linux";
+    sha256 = "12pn6nwzzwsf0cnm53nsmrhlv35mz34vy8x52d7bk0cn7kh6rjfh";
+  };
+in appimageTools.wrapType2 {
+  inherit pname version src;
+  meta = {
+    description = "Digital Painting Software";
+    homepage = "https://firealpaca.com/";
+    downloadPage = "https://firealpaca.com/download";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ _34j ];
+    mainProgram = pname;
+    platforms = [ "x86_64-linux" ];
+  };
+}
