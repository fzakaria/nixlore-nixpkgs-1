From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.manim: don't depend on texlive.ms
Date: Mon, 28 Oct 2024 01:47:26 +0000
Message-ID: <351790.patch.9cae926b64e8@nixpkgs.nixlore.dev>
In-Reply-To: <351790@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790/commits/9cae926b64e8bc770383adcb9976a75636ec7b87
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://new.ctan.org/pkg/ms it was split into other
packages.

According to
https://github.com/3b1b/manim/blob/master/manimlib/tex_templates.yml
only ragged2e is used (already depended on).
---
 pkgs/development/python-modules/manim/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
index 8ebb32020b1f..1cf47a981770 100644
--- a/pkgs/development/python-modules/manim/default.nix
+++ b/pkgs/development/python-modules/manim/default.nix
@@ -153,7 +153,6 @@ let
       everysel
       preview
       doublestroke
-      ms
       setspace
       rsfs
       relsize
