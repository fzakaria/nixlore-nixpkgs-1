From: "Charles Hovine" <hovinecharles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.certbot-dns-linode: init at 2.11.0
Date: Tue, 30 Jul 2024 19:40:34 +0000
Message-ID: <331147.patch.4c0822f195bf@nixpkgs.nixlore.dev>
In-Reply-To: <331147@nixpkgs.nixlore.dev>
References: <331147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331147/commits/4c0822f195bf45229d28654977c54310fb66018a
X-GitHub-Login: chovine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../certbot-dns-linode/default.nix            | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 45 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/certbot-dns-linode/default.nix

diff --git a/pkgs/development/python-modules/certbot-dns-linode/default.nix b/pkgs/development/python-modules/certbot-dns-linode/default.nix
new file mode 100644
index 000000000000..1904267c7e7b
--- /dev/null
+++ b/pkgs/development/python-modules/certbot-dns-linode/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  setuptools,
+  acme,
+  certbot,
+  dns-lexicon,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "certbot-dns-linode";
+
+  inherit (certbot) src version;
+  disabled = pythonOlder "3.6";
+
+  sourceRoot = "${src.name}/certbot-dns-linode";
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  dependencies = [
+    acme
+    certbot
+    dns-lexicon
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [
+    "-o cache_dir=$(mktemp -d)"
+
+    # Monitor https://github.com/certbot/certbot/issues/9606 for a solution
+    "-W"
+    "ignore::DeprecationWarning"
+  ];
+
+  meta = certbot.meta // {
+    description = "Linode DNS Authenticator plugin for Certbot";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65b291f35ddc..f29d696728fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8822,7 +8822,8 @@ with pkgs;
   certbot = python3.pkgs.toPythonApplication python3.pkgs.certbot;
 
   certbot-full = certbot.withPlugins (cp: with cp; [
-    certbot-dns-cloudflare
+    # FIXME unbreak certbot-dns-cloudflare
+    certbot-dns-linode
     certbot-dns-google
     certbot-dns-ovh
     certbot-dns-rfc2136
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02b18c2abbbf..247f69c88797 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2170,6 +2170,8 @@ self: super: with self; {
 
   certbot-dns-cloudflare = callPackage ../development/python-modules/certbot-dns-cloudflare { };
 
+  certbot-dns-linode = callPackage ../development/python-modules/certbot-dns-linode { };
+
   certbot-dns-google = callPackage ../development/python-modules/certbot-dns-google { };
 
   certbot-dns-inwx = callPackage ../development/python-modules/certbot-dns-inwx { };
