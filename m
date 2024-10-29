From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/35] darwin.libpcap: remove code for macOS < 11
Date: Tue, 29 Oct 2024 15:25:58 +0000
Message-ID: <352129.patch.1b30d9b9f0ee@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/1b30d9b9f0eeacfda4e0984bf8603f78864867e6
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/libpcap/package.nix           | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix
index 223dc3858a94..0cc81e440070 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  apple-sdk_11,
   apple-sdk_15,
   bison,
   bluez,
@@ -110,8 +109,6 @@ mkAppleDerivation {
     flex
   ] ++ lib.optionals withBluez [ bluez.dev ];
 
-  buildInputs = [ apple-sdk_11 ];
-
   meta = {
     description = "Packet Capture Library (with Apple modifications)";
     mainProgram = "pcap-config";
