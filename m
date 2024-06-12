From: "Samuel Hierholzer (Adfinis AG)" <samuel.hierholzer@adfinis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] oama: init at 0.13.3
Date: Wed, 12 Jun 2024 08:06:27 +0000
Message-ID: <319267.patch.4eebc5c1700e@nixpkgs.nixlore.dev>
In-Reply-To: <319267@nixpkgs.nixlore.dev>
References: <319267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319267/commits/4eebc5c1700eba1cb513c74b74ac4d344e0d6727
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/oama/default.nix | 69 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  7 ++++
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/tools/misc/oama/default.nix

diff --git a/pkgs/tools/misc/oama/default.nix b/pkgs/tools/misc/oama/default.nix
new file mode 100644
index 000000000000..aa73ad9aeeeb
--- /dev/null
+++ b/pkgs/tools/misc/oama/default.nix
@@ -0,0 +1,69 @@
+{ mkDerivation
+, lib
+, fetchFromGitHub
+, aeson
+, base
+, bytestring
+, containers
+, directory
+, hsyslog
+, http-conduit
+, http2
+, network-uri
+, optparse-applicative
+, pretty-simple
+, process
+, string-qq
+, strings
+, text
+, time
+, unix
+, utf8-string
+, twain
+, warp
+, yaml
+}:
+mkDerivation rec {
+  pname = "oama";
+  version = "0.13.3";
+
+  src = fetchFromGitHub {
+    owner = "pdobsan";
+    repo = pname;
+    rev = version;
+    hash = "sha256-6/Bx8CwBhpjHBVWT5XqrPDVIKAq/hNwo2oildl513UI=";
+  };
+
+  isLibrary = false;
+  isExecutable = true;
+  executableHaskellDepends = [
+    aeson
+    base
+    bytestring
+    containers
+    directory
+    hsyslog
+    http-conduit
+    http2
+    network-uri
+    optparse-applicative
+    pretty-simple
+    process
+    string-qq
+    strings
+    text
+    time
+    unix
+    utf8-string
+    twain
+    warp
+    yaml
+  ];
+
+  mainProgram = "oama";
+  license = lib.licenses.bsd3;
+  description = "OAuth credential Manager";
+  homepage = "https://github.com/pdobsan/oama";
+  maintainers = with lib.maintainers; [ melkor333 ];
+  platforms = lib.platforms.linux;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e7b4a1458b7..16421985d19d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1962,6 +1962,13 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) Security;
   };
 
+  oama = (haskellPackages.callPackage ../tools/misc/oama { }).overrideScope (final: prev: {
+    # Dependency twain requires an older version of http2, and we cannot mix
+    # versions of transitive dependencies.
+    http2 = final.http2_3_0_3;
+    warp = final.warp_3_3_30;
+  });
+
   ocs-url = libsForQt5.callPackage ../tools/misc/ocs-url { };
 
   openbugs = pkgsi686Linux.callPackage ../applications/science/machine-learning/openbugs { };
