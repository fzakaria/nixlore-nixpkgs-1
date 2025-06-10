From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] technitium-dns-server: add runtime dependency on libmsquic
Date: Tue, 10 Jun 2025 12:05:45 +0000
Message-ID: <415555.patch.42c1b3fc63fc@nixpkgs.nixlore.dev>
In-Reply-To: <415555@nixpkgs.nixlore.dev>
References: <415555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415555/commits/42c1b3fc63fc3270c19baf7eb7e80cc7912de731
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #397623
---
 pkgs/by-name/te/technitium-dns-server/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
index cc4e589eb38e..dcf44fab3ee5 100644
--- a/pkgs/by-name/te/technitium-dns-server/package.nix
+++ b/pkgs/by-name/te/technitium-dns-server/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   dotnetCorePackages,
   technitium-dns-server-library,
+  libmsquic,
   nixosTests,
   nix-update-script,
 }:
@@ -36,6 +37,10 @@ buildDotnetModule rec {
     mv $out/bin/DnsServerApp $out/bin/technitium-dns-server
   '';
 
+  runtimeDeps = [
+    libmsquic
+  ];
+
   passthru.tests = {
     inherit (nixosTests) technitium-dns-server;
   };
