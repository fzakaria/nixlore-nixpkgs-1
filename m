From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pythonocc-core: fix build
Date: Sun, 19 May 2024 18:52:42 +0000
Message-ID: <312962.patch.0c936f246669@nixpkgs.nixlore.dev>
In-Reply-To: <312962@nixpkgs.nixlore.dev>
References: <312962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312962/commits/0c936f2466697f9b7c706b3aaa394f35ab0e41fa
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `opencascade-occt` and `python3Packages.pythonocc-core` versions
need to match. `opencascade-occt` was upgraded in
https://github.com/NixOS/nixpkgs/pull/309347 but the corresponding
version of `pythonocc-core` is not released yet. Also, the
corresponding version of `pythonocc-core` will need at least swig
4.1.1 to build.

For now, just build `pythonocc-core` with the previous version of
`opencascade-occt`, which luckily is also still in nixpkgs.

Fixes https://github.com/NixOS/nixpkgs/issues/312955
---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 455b2ddbff3b..0f92662de661 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12494,6 +12494,7 @@ self: super: with self; {
     inherit (pkgs) fontconfig rapidjson;
     inherit (pkgs.xorg) libX11 libXi libXmu libXext;
     inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa;
+    opencascade-occt = pkgs.opencascade-occt_7_6;
   });
 
   python-olm = callPackage ../development/python-modules/python-olm { };
