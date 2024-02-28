From: "Dries De Peuter" <dries@stenic.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] projecthelper: init at 0.5.1
Date: Wed, 28 Feb 2024 23:21:27 +0000
Message-ID: <292183.patch.0641cf8f2bb9@nixpkgs.nixlore.dev>
In-Reply-To: <292183@nixpkgs.nixlore.dev>
References: <292183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292183/commits/0641cf8f2bb9335e8b3c7924c05225f93587d7e7
X-GitHub-Login: NoUseFreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projecthelper/package.nix | 63 +++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/pr/projecthelper/package.nix

diff --git a/pkgs/by-name/pr/projecthelper/package.nix b/pkgs/by-name/pr/projecthelper/package.nix
new file mode 100644
index 000000000000..b9dd41b061e9
--- /dev/null
+++ b/pkgs/by-name/pr/projecthelper/package.nix
@@ -0,0 +1,63 @@
+{
+system ? builtins.currentSystem
+, lib
+, fetchurl
+, installShellFiles
+, stdenvNoCC
+}:
+let
+  shaMap = {
+    i686-linux = "1k5w027lq4vhcm7gvpm8wyak7p5bfazn9sxgqmp9x5b1ymjgrwp9";
+    x86_64-linux = "04rqdm37f79car2jvy7ifzh7qx4g5flzg94m0jlz2mkd4y66ksll";
+    aarch64-linux = "1h6mc0anwf4cd7xywbkslglssv3a6snmk06m8ypzmz3p1rnngy6c";
+    x86_64-darwin = "1y3n6s9ljmmp64ssx937mb34lrsy7kwch6pyxnf4alaqnjq1g6sq";
+    aarch64-darwin = "0gfvbw9rwqm9gnq7d67iz2h5vqmdx1r7mfbn3fg1jrd33q6pzwv5";
+  };
+
+  urlMap = {
+    i686-linux = "https://github.com/NoUseFreak/projecthelper/releases/download/v0.5.1/projecthelper_Linux_i386.tar.gz";
+    x86_64-linux = "https://github.com/NoUseFreak/projecthelper/releases/download/v0.5.1/projecthelper_Linux_x86_64.tar.gz";
+    aarch64-linux = "https://github.com/NoUseFreak/projecthelper/releases/download/v0.5.1/projecthelper_Linux_arm64.tar.gz";
+    x86_64-darwin = "https://github.com/NoUseFreak/projecthelper/releases/download/v0.5.1/projecthelper_Darwin_x86_64.tar.gz";
+    aarch64-darwin = "https://github.com/NoUseFreak/projecthelper/releases/download/v0.5.1/projecthelper_Darwin_arm64.tar.gz";
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "projecthelper";
+  version = "0.5.1";
+  src = fetchurl {
+    url = urlMap.${system};
+    sha256 = shaMap.${system};
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -vr ./projecthelper $out/bin/projecthelper
+    installManPage ./manpages/projecthelper.1.gz
+  '';
+
+  system = system;
+
+  meta = {
+    description = "Project helper tries to save time";
+    homepage = "https://github.com/nousefreak/projecthelper";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ NoUseFreak ];
+
+
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "i686-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+  };
+}
+
