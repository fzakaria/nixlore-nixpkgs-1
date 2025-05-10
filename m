From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratox: drop
Date: Sat, 10 May 2025 17:45:44 +0000
Message-ID: <405951.patch.58a0f23bb9aa@nixpkgs.nixlore.dev>
In-Reply-To: <405951@nixpkgs.nixlore.dev>
References: <405951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405951/commits/58a0f23bb9aa4c330196c90b20002c15e5140057
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream has been dead since 2019, the build still works because of the cache
---
 pkgs/by-name/ra/ratox/package.nix | 42 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/ra/ratox/package.nix

diff --git a/pkgs/by-name/ra/ratox/package.nix b/pkgs/by-name/ra/ratox/package.nix
deleted file mode 100644
index 77e6b356a339..000000000000
--- a/pkgs/by-name/ra/ratox/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  libtoxcore,
-  conf ? null,
-}:
-
-let
-  configFile = lib.optionalString (conf != null) (builtins.toFile "config.h" conf);
-
-in
-stdenv.mkDerivation {
-  pname = "ratox";
-  version = "0.4.20180303";
-
-  src = fetchgit {
-    url = "git://git.2f30.org/ratox.git";
-    rev = "269f7f97fb374a8f9c0b82195c21de15b81ddbbb";
-    sha256 = "0bpn37h8jvsqd66fkba8ky42nydc8acawa5x31yxqlxc8mc66k74";
-  };
-
-  buildInputs = [ libtoxcore ];
-
-  preConfigure = ''
-    substituteInPlace config.mk \
-      --replace '-lsodium -lopus -lvpx ' ""
-
-    ${lib.optionalString (conf != null) "cp ${configFile} config.def.h"}
-  '';
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  meta = with lib; {
-    description = "FIFO based tox client";
-    mainProgram = "ratox";
-    homepage = "http://ratox.2f30.org/";
-    license = licenses.isc;
-    maintainers = with maintainers; [ ehmry ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 08350e4c731c..2fef32d0315e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1597,6 +1597,7 @@ mapAliases {
   rambox-pro = rambox; # Added 2022-12-12
   rapidjson-unstable = lib.warnOnInstantiate "'rapidjson-unstable' has been renamed to 'rapidjson'" rapidjson; # Added 2024-07-28
   rargs = throw "'rargs' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
+  ratox = throw "'ratox' has been removed because its upstream is unavailable"; # Added 2025-05-10
   rebazel = throw "'rebazel' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
   redocly-cli = redocly; # Added 2024-04-14
   redpanda = redpanda-client; # Added 2023-10-14
