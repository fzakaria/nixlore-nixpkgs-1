From: "Midas" <mulligansecurity@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] onionbalance: init at 0.2.3
Date: Tue, 04 Feb 2025 23:28:36 +0000
Message-ID: <379439.patch.3cee08052a9e@nixpkgs.nixlore.dev>
In-Reply-To: <379439@nixpkgs.nixlore.dev>
References: <379439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379439/commits/3cee08052a9e5805a2696a030e4806708655b6f9
X-GitHub-Login: MulliganSecurity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Onionbalance allows users to setup load balancing for onion services
on tor.
---
 maintainers/maintainer-list.nix          | 17 +++++
 pkgs/by-name/on/onionbalance/package.nix | 90 ++++++++++++++++++++++++
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/on/onionbalance/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6df277407af4..1708b3faa880 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4625,6 +4625,11 @@
     githubId = 87764;
     name = "Ben Ford";
   };
+  commiterate = {
+    github = "commiterate";
+    githubId = 111539270;
+    name = "commiterate";
+  };
   CompEng0001 = {
     email = "sb1501@canterbury.ac.uk";
     github = "CompEng0001";
@@ -6876,6 +6881,12 @@
     github = "emilytrau";
     githubId = 13267947;
   };
+  Emin017 = {
+    email = "cchuqiming@gmail.com";
+    github = "Emin017";
+    githubId = 99674037;
+    name = "Qiming Chu";
+  };
   emmabastas = {
     email = "emma.bastas@protonmail.com";
     matrix = "@emmabastas:matrix.org";
@@ -15851,6 +15862,12 @@
     githubId = 220262;
     name = "Ion Mudreac";
   };
+  MulliganSecurity = {
+    email = "mulligansecurity@riseup.net";
+    github = "MulliganSecurity";
+    githubId = 196982523;
+    name = "MulliganSecurity";
+  };
   multisn8 = {
     email = "all-things-nix@multisamplednight.com";
     github = "MultisampledNight";
diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
new file mode 100644
index 000000000000..88e3803ad526
--- /dev/null
+++ b/pkgs/by-name/on/onionbalance/package.nix
@@ -0,0 +1,90 @@
+{
+  fetchFromGitLab,
+  python312Packages,
+  python312,
+  python3,
+  tor,
+  lib,
+  symlinkJoin,
+}:
+
+let
+  src = fetchFromGitLab {
+    domain = "gitlab.torproject.org";
+    owner = "tpo";
+    repo = "onion-services/onionbalance";
+    rev = "2de68025d2ba786936cc9dad67b62360e0a1294b";
+    sha256 = "sha256-Fn62GtA62kkjqHsMmDLIenM5+mxVcVUSS32ADUYGND4=";
+  };
+
+  onionbalance = python312Packages.buildPythonPackage rec {
+    inherit src;
+    pname = "onionbalance";
+    version = "0.2.3";
+    doCheck = false;
+    format = "pyproject";
+    dontCheckRuntimeDeps = true;
+    buildInputs = [ tor ];
+    propagatedBuildInputs = [
+      (python312.withPackages (
+        ps: with ps; [
+          cryptography
+          pycryptodomex
+          pyyaml
+          setproctitle
+          setuptools
+          stem
+        ]
+      ))
+    ];
+
+    meta = {
+      description = "Load balancing for onion services";
+      homepage = "https://gitlab.torproject.org/tpo/onion-services/onionbalance";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ MulliganSecurity ];
+      mainProgram = "onionbalance";
+      changelog = "https://gitlab.torproject.org/tpo/onion-services/onionbalance/-/tags/0.2.3";
+    };
+
+  };
+  onionbalance-config = python312Packages.buildPythonPackage rec {
+    inherit src;
+    pname = "onionbalance-config";
+    version = "0.2.3";
+    doCheck = false;
+    format = "pyproject";
+    dontCheckRuntimeDeps = true;
+    buildInputs = [ tor ];
+    propagatedBuildInputs = [
+      (python312.withPackages (
+        ps: with ps; [
+          cryptography
+          pycryptodomex
+          pyyaml
+          setproctitle
+          setuptools
+          stem
+        ]
+      ))
+    ];
+
+    meta = {
+      description = "onionbalance config generator";
+      homepage = "https://gitlab.torproject.org/tpo/onion-services/onionbalance";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ MulliganSecurity ];
+      platforms = platforms.linux;
+      mainProgram = "onionbalance-config";
+    };
+
+  };
+
+in
+symlinkJoin {
+  name = "onionbalance";
+  paths = [
+    onionbalance
+    onionbalance-config
+  ];
+}
