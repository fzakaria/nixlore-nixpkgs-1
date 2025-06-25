From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] responsively-app: mark as insecure
Date: Wed, 25 Jun 2025 15:41:41 +0000
Message-ID: <419935.patch.2a3134ee2f52@nixpkgs.nixlore.dev>
In-Reply-To: <419935@nixpkgs.nixlore.dev>
References: <419935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419935/commits/2a3134ee2f52bfaa8b4818d337eec2335ac8fcf2
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses electron 27 (EOL since over a year) and has been dropped in unstable
---
 pkgs/by-name/re/responsively-app/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/re/responsively-app/package.nix b/pkgs/by-name/re/responsively-app/package.nix
index f7fbe7c8dc9c..3603e6cdf3b6 100644
--- a/pkgs/by-name/re/responsively-app/package.nix
+++ b/pkgs/by-name/re/responsively-app/package.nix
@@ -26,6 +26,10 @@ appimageTools.wrapType2 rec {
   '';
 
   meta = {
+    knownVulnerabilities = [
+      "Uses electron 27 which is EOL and has multiple vulnerabilities"
+      "Has been dropped in Nixpkgs unstable and is unmaintained"
+    ];
     description = "Modified web browser that helps in responsive web development";
     mainProgram = "responsively-desktop";
     homepage = "https://responsively.app/";
