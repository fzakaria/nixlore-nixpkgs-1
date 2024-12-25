From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.pinecone-plugin-interface: init at 0.0.7
Date: Wed, 25 Dec 2024 12:52:21 +0000
Message-ID: <368113.patch.0b9c9f85cd48@nixpkgs.nixlore.dev>
In-Reply-To: <368113@nixpkgs.nixlore.dev>
References: <368113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368113/commits/0b9c9f85cd487b4d0670d4c938c7d03e84ab0b22
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pinecone-plugin-interface/default.nix     | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pinecone-plugin-interface/default.nix

diff --git a/pkgs/development/python-modules/pinecone-plugin-interface/default.nix b/pkgs/development/python-modules/pinecone-plugin-interface/default.nix
new file mode 100644
index 000000000000..69ad39d108fd
--- /dev/null
+++ b/pkgs/development/python-modules/pinecone-plugin-interface/default.nix
@@ -0,0 +1,31 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchPypi,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "pinecone-plugin-interface";
+  version = "0.0.7";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "pinecone_plugin_interface";
+    inherit version;
+    hash = "sha256-uOZnXkGEczOqE5I8xE2qP4VnbXFXMkaC3BZAWIqYKEY=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  meta = {
+    homepage = "https://www.pinecone.io/";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    description = "Plugin interface for the Pinecone python client";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f15d0ec2bb3e..6dd3441f9b53 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10270,6 +10270,8 @@ self: super: with self; {
 
   pinecone-client = callPackage ../development/python-modules/pinecone-client { };
 
+  pinecone-plugin-interface = callPackage ../development/python-modules/pinecone-plugin-interface { };
+
   psrpcore = callPackage ../development/python-modules/psrpcore { };
 
   pyaprilaire = callPackage ../development/python-modules/pyaprilaire { };
