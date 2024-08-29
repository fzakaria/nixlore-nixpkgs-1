From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cups: add 'cups-pdf' vm test to passthru.tests
Date: Thu, 29 Aug 2024 14:29:14 +0000
Message-ID: <338193.patch.377cbbdc3001@nixpkgs.nixlore.dev>
In-Reply-To: <338193@nixpkgs.nixlore.dev>
References: <338193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338193/commits/377cbbdc3001d85242b21bb89823c69abf1765ba
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While aimed at the cups-pdf printing package,
this vm tests also serves as a test for
the cups printing module in general.
---
 pkgs/misc/cups/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
index 4c9d2de10873..566632d74d78 100644
--- a/pkgs/misc/cups/default.nix
+++ b/pkgs/misc/cups/default.nix
@@ -138,6 +138,7 @@ stdenv.mkDerivation rec {
 
   passthru.tests = {
     inherit (nixosTests)
+      cups-pdf
       printing-service
       printing-socket
     ;
