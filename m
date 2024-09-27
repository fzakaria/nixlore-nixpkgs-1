From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x509-limbo: remove
Date: Fri, 27 Sep 2024 05:42:14 +0000
Message-ID: <344812.patch.3f8923358716@nixpkgs.nixlore.dev>
In-Reply-To: <344812@nixpkgs.nixlore.dev>
References: <344812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344812/commits/3f8923358716e2e18bdb01798a99f0a7f76f619b
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x5/x509-limbo/package.nix | 48 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/x5/x509-limbo/package.nix

diff --git a/pkgs/by-name/x5/x509-limbo/package.nix b/pkgs/by-name/x5/x509-limbo/package.nix
deleted file mode 100644
index 0971d8b6cd45..000000000000
--- a/pkgs/by-name/x5/x509-limbo/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib
-, fetchFromGitHub
-, python3
-}:
-
-python3.pkgs.buildPythonPackage {
-  pname = "x509-limbo";
-  version = "unstable-2024-03-13";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "C2SP";
-    repo = "x509-limbo";
-    rev = "a04fb05cf132e1405f71c12616cf0aead829909a";
-    hash = "sha256-TA4ciHkXg/RKzcIs2bwpx7CxsQDyQMG636Rr74xPsBA=";
-  };
-
-  dependencies = with python3.pkgs; [
-    flit-core
-
-    requests
-    pydantic
-    jinja2
-    cryptography
-    pyopenssl
-    pyyaml
-    certvalidator
-    certifi
-  ];
-
-  postInstall = ''
-    mkdir -p $out/share
-    cp limbo.json $out/share/
-
-    wrapProgram $out/bin/limbo \
-      --append-flags "--limbo $out/share/limbo.json"
-  '';
-
-  meta = with lib; {
-    homepage = "https://x509-limbo.com/";
-    description = "Suite of testvectors for X.509 certificate path validation and tools for building them";
-    mainProgram = "limbo";
-
-    license = licenses.asl20;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ baloo ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2014b9ce30fc..339c3095d45b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1232,6 +1232,7 @@ mapAliases {
 
   ### X ###
 
+  x509-limbo = throw "'x509-limbo' has been removed from nixpkgs"; # Added 2024-10-22
   xbmc-retroarch-advanced-launchers = throw "'xbmc-retroarch-advanced-launchers' has been renamed to/replaced by 'kodi-retroarch-advanced-launchers'"; # Converted to throw 2024-10-17
   xdg_utils = throw "'xdg_utils' has been renamed to/replaced by 'xdg-utils'"; # Converted to throw 2024-10-17
   xen-light = throw "'xen-light' has been renamed to/replaced by 'xen-slim'"; # Added 2024-06-30
