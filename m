From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpupower: add `which` to nativeBuildInputs
Date: Tue, 21 Jan 2025 20:30:00 +0000
Message-ID: <375631.patch.4d1d8f627203@nixpkgs.nixlore.dev>
In-Reply-To: <375631@nixpkgs.nixlore.dev>
References: <375631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375631/commits/4d1d8f6272035a99fed982abdecc349d48c50baa
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linux >= 6.13 requires this.

(cherry picked from commit bd3ea645591cd61e8140067b459e974f756b528a)
---
 pkgs/os-specific/linux/cpupower/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/cpupower/default.nix b/pkgs/os-specific/linux/cpupower/default.nix
index 46b0e95b3b20..c2e881b33c31 100644
--- a/pkgs/os-specific/linux/cpupower/default.nix
+++ b/pkgs/os-specific/linux/cpupower/default.nix
@@ -5,13 +5,17 @@
   kernel,
   pciutils,
   gettext,
+  which,
 }:
 
 stdenv.mkDerivation {
   pname = "cpupower";
   inherit (kernel) version src patches;
 
-  nativeBuildInputs = [ gettext ];
+  nativeBuildInputs = [
+    gettext
+    which
+  ];
   buildInputs = [ pciutils ];
 
   postPatch = ''
