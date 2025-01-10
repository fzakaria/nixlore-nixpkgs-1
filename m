From: "SpiritLooper" <julienclaisse@orange.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt: fix urllib.parse module
Date: Fri, 10 Jan 2025 09:21:28 +0000
Message-ID: <372604.patch.55e1713d43fe@nixpkgs.nixlore.dev>
In-Reply-To: <372604@nixpkgs.nixlore.dev>
References: <372604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372604/commits/55e1713d43fee296bbe9c1131ae0fb83266a7c1e
X-GitHub-Login: SpiritLooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch applied from Fedora
https://src.fedoraproject.org/rpms/salt/blob/1c6e7b7a88fb81902f5fcee32e04fa80713b81f8/f/urllib.patch
---
 pkgs/by-name/sa/salt/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sa/salt/package.nix b/pkgs/by-name/sa/salt/package.nix
index 206d43ed2284..7bf4fa6866df 100644
--- a/pkgs/by-name/sa/salt/package.nix
+++ b/pkgs/by-name/sa/salt/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   python3,
+  fetchpatch,
   fetchPypi,
   openssl,
   # Many Salt modules require various Python modules to be installed,
@@ -21,6 +22,11 @@ python3.pkgs.buildPythonApplication rec {
 
   patches = [
     ./fix-libcrypto-loading.patch
+    (fetchpatch {
+      name = "urllib.patch";
+      url = "https://src.fedoraproject.org/rpms/salt/raw/1c6e7b7a88fb81902f5fcee32e04fa80713b81f8/f/urllib.patch";
+      hash = "sha256-yldIurafduOAYpf2X0PcTQyyNjz5KKl/N7J2OTEF/c0=";
+    })
   ];
 
   postPatch = ''
