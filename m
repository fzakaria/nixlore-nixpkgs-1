From: =?utf-8?q?Alexander_Aleksandrovi=C4=8D_Klimov?= <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Build icinga2 with libedit
Date: Tue, 21 Jan 2025 12:26:50 +0000
Message-ID: <375517.patch.4b2ebc71011b@nixpkgs.nixlore.dev>
In-Reply-To: <375517@nixpkgs.nixlore.dev>
References: <375517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375517/commits/4b2ebc71011b8110c4b968d025b4bb0580885190
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CLI command `icinga2 console` is much easier to use then.
---
 pkgs/servers/monitoring/icinga2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
index 9a0eabc34280..f3ebbcdea499 100644
--- a/pkgs/servers/monitoring/icinga2/default.nix
+++ b/pkgs/servers/monitoring/icinga2/default.nix
@@ -8,6 +8,7 @@
   bison,
   systemd,
   boost186,
+  libedit,
   openssl,
   patchelf,
   mariadb-connector-c,
@@ -81,6 +82,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     boost186
+    libedit
     openssl
     systemd
   ] ++ lib.optional withPostgresql postgresql;
