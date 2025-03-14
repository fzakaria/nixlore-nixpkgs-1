From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird: use the monthly release version by default
Date: Fri, 14 Mar 2025 13:28:19 +0000
Message-ID: <389819.patch.154457c1d9ff@nixpkgs.nixlore.dev>
In-Reply-To: <389819@nixpkgs.nixlore.dev>
References: <389819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389819/commits/154457c1d9ff633f36ddce59087da7cff2044250
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official Thunderbird website now recommends the latest release by default.
---
 .../networking/mailreaders/thunderbird/packages.nix            | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index ab4f0041d465..b3c147621977 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -82,8 +82,7 @@ let
 
 in
 rec {
-  # Upstream claims -latest is "for testing purposes only". Stick to -esr until this changes.
-  thunderbird = thunderbird-esr;
+  thunderbird = thunderbird-latest;
 
   thunderbird-latest = common {
     version = "136.0";
