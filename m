From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peroxide: remove
Date: Mon, 31 Mar 2025 18:38:28 +0000
Message-ID: <394975.patch.0f4e17bd7ef3@nixpkgs.nixlore.dev>
In-Reply-To: <394975@nixpkgs.nixlore.dev>
References: <394975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394975/commits/0f4e17bd7ef3174c32bcf35e39e2c865df81312e
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peroxide has been abandoned upstream.
---
 pkgs/by-name/pe/peroxide/package.nix | 42 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/pe/peroxide/package.nix

diff --git a/pkgs/by-name/pe/peroxide/package.nix b/pkgs/by-name/pe/peroxide/package.nix
deleted file mode 100644
index b3cae30ade3f..000000000000
--- a/pkgs/by-name/pe/peroxide/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildGo122Module,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGo122Module rec {
-  pname = "peroxide";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "ljanyst";
-    repo = "peroxide";
-    rev = "v${version}";
-    sha256 = "sha256-6Jb1i4aNjeemiQp9FF/KGyZ+Evom9PPBvARbJWyrhok=";
-  };
-
-  vendorHash = "sha256-kuFlkkMkCKO5Rrh1EoyVdaykvxTfchK2l1/THqTBeAY=";
-
-  postPatch = ''
-    # These tests connect to the internet, which does not work in sandboxed
-    # builds, so skip these.
-    rm pkg/pmapi/dialer_pinning_test.go \
-       pkg/pmapi/dialer_proxy_provider_test.go \
-       pkg/pmapi/dialer_proxy_test.go
-  '';
-
-  passthru.tests.peroxide = nixosTests.peroxide;
-
-  meta = with lib; {
-    homepage = "https://github.com/ljanyst/peroxide";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ aidalgol ];
-    description = "Unofficial ProtonMail bridge";
-    longDescription = ''
-      Peroxide is a fork of the official ProtonMail bridge that aims to be
-      similar to Hydroxide while reusing as much code from the official bridge
-      as possible.
-    '';
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8ccf7791d8c6..ca53624cf161 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1158,6 +1158,7 @@ mapAliases {
   percona-server_lts = percona-server; # Added 2024-10-13
   percona-xtrabackup_innovation = lib.warnOnInstantiate "Percona upstream has decided to skip all Innovation releases of MySQL and only release LTS versions." percona-xtrabackup; # Added 2024-10-13
   percona-xtrabackup_lts = percona-xtrabackup; # Added 2024-10-13
+  peroxide = throw "'peroxide' has been dropped due to lack of upstream maintenance."; # Added 2025-03-31
   pentablet-driver = xp-pen-g430-driver; # Added 2022-06-23
   perldevel = throw "'perldevel' has been dropped due to lack of updates in nixpkgs and lack of consistent support for devel versions by 'perl-cross' releases, use 'perl' instead";
   perldevelPackages = perldevel;
