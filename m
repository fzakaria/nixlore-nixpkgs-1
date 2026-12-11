From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-lpmd: 0.1.0-unstable-2026-09-23 -> 0.1.1
Date: Fri, 11 Dec 2026 14:05:48 +0000
Message-ID: <600612.r6300002788@nixpkgs.nixlore.dev>
In-Reply-To: <600612@nixpkgs.nixlore.dev>
References: <600612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600612#pullrequestreview-6300002788
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211140548.mNw71waXGHqFOBCQ7YHQEo7D2-xoWyx_vVSkkmrQGas@z>

Changes requested.

Thanks for the quick update!

Some further adaptation might be needed.
```
diff --git a/nixos/modules/services/hardware/intel-lpmd.nix b/nixos/modules/services/hardware/intel-lpmd.nix
index 8e8d75f..a4f2c1b 100644
--- a/nixos/modules/services/hardware/intel-lpmd.nix
+++ b/nixos/modules/services/hardware/intel-lpmd.nix
@@ -12,6 +12,7 @@ let
     "intel_lpmd_config_F6_M170.xml"
     "intel_lpmd_config_F6_M181.xml"
     "intel_lpmd_config_F6_M189.xml"
+    "intel_lpmd_config_F6_M197.xml"
     "intel_lpmd_config_F6_M204.xml"
     "intel_lpmd_config_F6_M213.xml"
     "process_cpuset.xml"
diff --git a/pkgs/by-name/in/intel-lpmd/package.nix b/pkgs/by-name/in/intel-lpmd/package.nix
index 5adc955..8b3c2e1 100644
--- a/pkgs/by-name/in/intel-lpmd/package.nix
+++ b/pkgs/by-name/in/intel-lpmd/package.nix
@@ -10,6 +10,7 @@
   systemdLibs,
   upower,
   coreutils,
+  versionCheckHook,
   configDirPrefix ? "/etc",
 }:
 let
@@ -55,6 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/intel/intel-lpmd";
     description = "Daemon that optimizes active idle power on Intel CPUs";
```
Also regarding default enabling, please note a [known issue with `<Mode>0</Mode>`](https://github.com/intel/intel-lpmd/blob/v0.1.1/README.md#L194-L201) on Arrow Lake-H and Wildcat Lake where an unclean exit leaves systemd slices restricted until reboot or manual cleanup.)
