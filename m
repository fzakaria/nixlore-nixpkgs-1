From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goaccess: 1.9.3 -> 1.9.4
Date: Tue, 01 Apr 2025 12:43:32 +0000
Message-ID: <395162.patch.6699a10bc2f7@nixpkgs.nixlore.dev>
In-Reply-To: <395162@nixpkgs.nixlore.dev>
References: <395162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395162/commits/6699a10bc2f77d89af4791ff3d47f75e97d4cd35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goaccess/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goaccess/package.nix b/pkgs/by-name/go/goaccess/package.nix
index 82979ab9de38..c017143fb1aa 100644
--- a/pkgs/by-name/go/goaccess/package.nix
+++ b/pkgs/by-name/go/goaccess/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "goaccess";
-  version = "1.9.3";
+  version = "1.9.4";
 
   src = fetchFromGitHub {
     owner = "allinurl";
     repo = "goaccess";
     tag = "v${version}";
-    hash = "sha256-ZOngDAHA88YQvkx2pk5ZSpBzxqelvCIR4z5hiFmfGyc=";
+    hash = "sha256-KevxuZuIrMybNlPZgVDLO0zQe4LfAKxfVBbHnyTUC/o=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -36,6 +36,12 @@ stdenv.mkDerivation rec {
     "--with-openssl"
   ] ++ lib.optionals withGeolocation [ "--enable-geoip=mmdb" ];
 
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      "-DHOST_NAME_MAX=_POSIX_HOST_NAME_MAX"
+    ]
+  );
+
   meta = with lib; {
     description = "Real-time web log analyzer and interactive viewer that runs in a terminal in *nix systems";
     homepage = "https://goaccess.io";
