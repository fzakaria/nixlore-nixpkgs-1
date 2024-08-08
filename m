From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/24] top-level/release-perl.nix: init Hydra job set for perlPackages
Date: Thu, 08 Aug 2024 19:56:59 +0000
Message-ID: <333286.patch.95434d510b13@nixpkgs.nixlore.dev>
In-Reply-To: <333286@nixpkgs.nixlore.dev>
References: <333286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333286/commits/95434d510b1383a834f240cb545d1cccd36603ff
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-perl.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/top-level/release-perl.nix

diff --git a/pkgs/top-level/release-perl.nix b/pkgs/top-level/release-perl.nix
new file mode 100644
index 000000000000..2443c7efa6fe
--- /dev/null
+++ b/pkgs/top-level/release-perl.nix
@@ -0,0 +1,19 @@
+/*
+  This is the Hydra jobset for the `perl-updates` branch in Nixpkgs.
+  The jobset can be tested by:
+
+  $ hydra-eval-jobs pkgs/top-level/release-perl.nix
+*/
+
+{
+  supportedSystems ? [
+    "x86_64-linux"
+    "aarch64-linux"
+  ],
+}:
+
+let
+  inherit (import ./release-lib.nix { inherit supportedSystems; }) mapTestOn packagePlatforms pkgs;
+
+in
+mapTestOn { perlPackages = packagePlatforms pkgs.perlPackages; }
