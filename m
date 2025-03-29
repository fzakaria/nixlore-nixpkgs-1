From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mpv: fix keybinds not working
Date: Sat, 29 Mar 2025 12:05:31 +0000
Message-ID: <394298.patch.ddc6481cf549@nixpkgs.nixlore.dev>
In-Reply-To: <394298@nixpkgs.nixlore.dev>
References: <394298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394298/commits/ddc6481cf5493b0bbda580185231949318d4ec0b
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpv/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
index e6460bec7a88..716a51f00d86 100644
--- a/pkgs/development/python-modules/mpv/default.nix
+++ b/pkgs/development/python-modules/mpv/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   pythonOlder,
   mpv,
   setuptools,
@@ -20,6 +21,14 @@ buildPythonPackage rec {
     hash = "sha256-2sYWTzj7+ozezNX0uFdJW+A0K6bwAmiVvqo/lr9UToA=";
   };
 
+  patches = [
+    # https://github.com/jellyfin/jellyfin-mpv-shim/issues/448
+    (fetchpatch {
+      url = "https://github.com/jaseg/python-mpv/commit/12850b34bd3b64704f8abd30341a647a73719267.patch";
+      hash = "sha256-2O7w8PeWinCzrigGX3IV+9PVCtU9KCM2UJ32Y1kE6m0=";
+    })
+  ];
+
   disabled = pythonOlder "3.9";
 
   nativeBuildInputs = [ setuptools ];
