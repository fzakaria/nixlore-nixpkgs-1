From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] thunderbird-115: 115.15.0 -> 115.16.0esr
Date: Fri, 11 Oct 2024 20:58:14 +0000
Message-ID: <347987.patch.277172463784@nixpkgs.nixlore.dev>
In-Reply-To: <347987@nixpkgs.nixlore.dev>
References: <347987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347987/commits/2771724637847cebc05cf6009108f9f6b0f1f69a
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-9680.
https://www.mozilla.org/en-US/security/advisories/mfsa2024-52/

https://www.thunderbird.net/en-US/thunderbird/115.16.0esr/releasenotes/
---
 .../networking/mailreaders/thunderbird/packages.nix          | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index 41c7c27a1b48..4c7a5bac3884 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -56,12 +56,13 @@ in rec {
   thunderbird = thunderbird-128;
 
   thunderbird-115 = common {
-    version = "115.15.0";
-    sha512 = "b161b99e09b6d1ba833f77264e35034ad199438b4fc88d244a6b68c84693fa2e90fbab60dafb827a2e23b37c484f9843a58751d93826ba7cdd0391114d253de2";
+    version = "115.16.0esr";
+    sha512 = "1c70050a773c92593dca2a34b25e9e6edcef6fbb9b081024e4dba024450219e06aace52d9fb90ccc2e8069b7bba0396258c86cc19848a7ac705b42641f6e36a5";
 
     updateScript = callPackage ./update.nix {
       attrPath = "thunderbirdPackages.thunderbird-115";
       versionPrefix = "115";
+      versionSuffix = "esr";
     };
   };
 
