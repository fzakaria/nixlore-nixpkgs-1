From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-chip-core: add references to upstream issue
Date: Fri, 05 Jan 2024 12:57:13 +0000
Message-ID: <278923.patch.527372860067@nixpkgs.nixlore.dev>
In-Reply-To: <278923@nixpkgs.nixlore.dev>
References: <278923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278923/commits/527372860067cfd60ce6e6aa3d252fdf67607b33
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make it easier to find out why home-assistent build-depends
on packages marked insecure
---
 .../python-modules/home-assistant-chip-core/default.nix          | 1 +
 pkgs/top-level/release-python.nix                                | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/home-assistant-chip-core/default.nix b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
index 91cc9c65b13c..681a11789a92 100644
--- a/pkgs/development/python-modules/home-assistant-chip-core/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
@@ -60,6 +60,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     libnl
+    # https://github.com/home-assistant-libs/chip-wheels/issues/24
     openssl_1_1
   ];
 
diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index bc54860d45f6..513405fc24af 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -16,6 +16,7 @@
       # Keep evaluating home-assistant, which is transitively affected
       # by home-assistant-chip-core consuming OpenSSL 1.1. Affects roughly
       # 800 jobs.
+      # https://github.com/home-assistant-libs/chip-wheels/issues/24
       "openssl-1.1.1w"
     ];
   }; }
