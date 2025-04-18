From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pygame: add link to upstream issue for darwin segfaults
Date: Fri, 18 Apr 2025 12:31:44 +0000
Message-ID: <399729.patch.f16a08947c94@nixpkgs.nixlore.dev>
In-Reply-To: <399729@nixpkgs.nixlore.dev>
References: <399729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399729/commits/f16a08947c940ccd44bf2b0152fd6ebab3ca3813
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pygame/pygame/issues/4486
---
 pkgs/development/python-modules/pygame/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pygame/default.nix b/pkgs/development/python-modules/pygame/default.nix
index 238ec93abffc..f549bffc1d3b 100644
--- a/pkgs/development/python-modules/pygame/default.nix
+++ b/pkgs/development/python-modules/pygame/default.nix
@@ -124,6 +124,7 @@ buildPythonPackage rec {
     platforms = lib.platforms.unix;
     badPlatforms = [
       # Several tests segfault
+      # https://github.com/pygame/pygame/issues/4486
       lib.systems.inspect.patterns.isDarwin
     ];
   };
