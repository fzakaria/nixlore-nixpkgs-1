From: "Yang, Bo" <yang-bo@yang-bo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-agent: move runtime dependencies to `pkgs.waagent`
Date: Thu, 23 Nov 2023 23:01:04 +0000
Message-ID: <269516.patch.3060128e25f0@nixpkgs.nixlore.dev>
In-Reply-To: <269516@nixpkgs.nixlore.dev>
References: <269516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269516/commits/3060128e25f04924580327d8ee1f0e966c7b9686
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-agent.nix  | 10 ---
 .../networking/cluster/waagent/default.nix    | 67 +++++++++++--------
 2 files changed, 38 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
index e712fac17a46..a8f3bb3ff848 100644
--- a/nixos/modules/virtualisation/azure-agent.nix
+++ b/nixos/modules/virtualisation/azure-agent.nix
@@ -241,16 +241,6 @@ in
       after = [ "network-online.target" "sshd.service" ];
       wants = [ "network-online.target" ];
 
-      path = [
-        pkgs.e2fsprogs
-        pkgs.bash
-
-        # waagent's Microsoft.OSTCExtensions.VMAccessForLinux needs Python 3
-        pkgs.python39
-
-        # waagent's Microsoft.CPlat.Core.RunCommandLinux needs lsof
-        pkgs.lsof
-      ];
       description = "Windows Azure Agent Service";
       unitConfig.ConditionPathExists = "/etc/waagent.conf";
       serviceConfig = {
diff --git a/pkgs/applications/networking/cluster/waagent/default.nix b/pkgs/applications/networking/cluster/waagent/default.nix
index d71e9fb7fb7d..265f6d72e4d3 100644
--- a/pkgs/applications/networking/cluster/waagent/default.nix
+++ b/pkgs/applications/networking/cluster/waagent/default.nix
@@ -10,33 +10,47 @@
   openssl,
   parted,
   procps, # for pidof,
-  python39, # the latest python version that waagent test against according to https://github.com/Azure/WALinuxAgent/blob/28345a55f9b21dae89472111635fd6e41809d958/.github/workflows/ci_pr.yml#L75
+  python39, # the latest python version that waagent tests against, according to https://github.com/Azure/WALinuxAgent/blob/28345a55f9b21dae89472111635fd6e41809d958/.github/workflows/ci_pr.yml#L75
   shadow, # for useradd, usermod
   util-linux, # for (u)mount, fdisk, sfdisk, mkswap
+  e2fsprogs,
+  bash,
+  lsof,
+  writeShellApplication,
 }:
 
 let
-  inherit (lib) makeBinPath;
+  walinuxagent = python39.pkgs.buildPythonPackage rec {
+    pname = "WALinuxAgent";
+    version = "2.8.0.11";
+    src = fetchFromGitHub {
+      owner = "Azure";
+      repo = "WALinuxAgent";
+      rev = "04ded9f0b708cfaf4f9b68eead1aef4cc4f32eeb";
+      sha256 = "0fvjanvsz1zyzhbjr2alq5fnld43mdd776r2qid5jy5glzv0xbhf";
+    };
+    patches = [
+      # Suppress the following error when waagent try to configure sshd:
+      # Read-only file system: '/etc/ssh/sshd_config'
+      ./dont-configure-sshd.patch
+    ];
+    doCheck = false;
+
+    propagatedBuildInputs = with python39.pkgs; [ distro ];
+
+    fixupPhase = ''
+      mkdir -p $out/bin/
+      WAAGENT=$(find $out -name waagent | grep sbin)
+      ln -s "$WAAGENT" $out/bin/waagent
+    '';
 
-in
-python39.pkgs.buildPythonPackage rec {
-  pname = "waagent";
-  version = "2.8.0.11";
-  src = fetchFromGitHub {
-    owner = "Azure";
-    repo = "WALinuxAgent";
-    rev = "04ded9f0b708cfaf4f9b68eead1aef4cc4f32eeb";
-    sha256 = "0fvjanvsz1zyzhbjr2alq5fnld43mdd776r2qid5jy5glzv0xbhf";
   };
-  patches = [
-    # Suppress the following error when waagent try to configure sshd:
-    # Read-only file system: '/etc/ssh/sshd_config'
-    ./dont-configure-sshd.patch
-  ];
-  doCheck = false;
 
-  buildInputs = with python39.pkgs; [ distro ];
-  runtimeDeps = [
+  pythonEnv = walinuxagent.pythonModule.withPackages (ps: [ walinuxagent ]);
+in writeShellApplication {
+  name = "waagent-${walinuxagent.version}";
+  runtimeInputs = [
+    pythonEnv
     findutils
     gnugrep
     gnused
@@ -49,18 +63,13 @@ python39.pkgs.buildPythonPackage rec {
     procps # for pidof
     shadow # for useradd, usermod
     util-linux # for (u)mount, fdisk, sfdisk, mkswap
+    e2fsprogs
+    bash
+    lsof # Microsoft.CPlat.Core.RunCommandLinux needs lsof
   ];
-
-  fixupPhase = ''
-     mkdir -p $out/bin/
-     WAAGENT=$(find $out -name waagent | grep sbin)
-     cp $WAAGENT $out/bin/waagent
-     wrapProgram "$out/bin/waagent" \
-         --prefix PYTHONPATH : $PYTHONPATH \
-         --prefix PATH : "${makeBinPath runtimeDeps}"
-     patchShebangs --build "$out/bin/"
+  text = ''
+    exec waagent "$@"
   '';
-
   meta = {
     description = "The Microsoft Azure Linux Agent (waagent)
                    manages Linux provisioning and VM interaction with the Azure
