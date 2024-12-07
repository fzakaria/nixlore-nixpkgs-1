From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chaos: add ldflags
Date: Sat, 07 Dec 2024 08:44:54 +0000
Message-ID: <362731.patch.3fea04cafcf8@nixpkgs.nixlore.dev>
In-Reply-To: <362731@nixpkgs.nixlore.dev>
References: <362731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362731/commits/3fea04cafcf86f5a139ab644b86e8d94b9b6d67c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chaos/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ch/chaos/package.nix b/pkgs/by-name/ch/chaos/package.nix
index 7d4e897c351d..0261a6e45caa 100644
--- a/pkgs/by-name/ch/chaos/package.nix
+++ b/pkgs/by-name/ch/chaos/package.nix
@@ -19,6 +19,11 @@ buildGoModule rec {
 
   subPackages = [ "cmd/chaos/" ];
 
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
   meta = with lib; {
     description = "Tool to communicate with Chaos DNS API";
     homepage = "https://github.com/projectdiscovery/chaos-client";
