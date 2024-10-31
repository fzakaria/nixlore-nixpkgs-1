From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darwin.libpcap: disable condition on PRIVATE to expose symbol
Date: Thu, 31 Oct 2024 23:52:52 +0000
Message-ID: <352747.patch.20863d466801@nixpkgs.nixlore.dev>
In-Reply-To: <352747@nixpkgs.nixlore.dev>
References: <352747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352747/commits/20863d46680149af58124e108d9f248cc312fb5c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/libpcap/package.nix           | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix
index 223dc3858a94..243f66f56d6b 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libpcap/package.nix
@@ -4,7 +4,6 @@
   apple-sdk_15,
   bison,
   bluez,
-  fetchFromGitHub,
   flex,
   mkAppleDerivation,
   stdenv,
@@ -92,6 +91,8 @@ mkAppleDerivation {
   postPatch = ''
     substituteInPlace libpcap/Makefile.in \
       --replace-fail '@PLATFORM_C_SRC@' '@PLATFORM_C_SRC@ pcap-darwin.c pcap-util.c pcapng.c'
+    substituteInPlace libpcap/pcap/pcap.h \
+      --replace-fail '#if PRIVATE' '#if 1'
   '';
 
   configureFlags = [
