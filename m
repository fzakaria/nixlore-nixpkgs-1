From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.imageio-ffmpeg: depends on setuptools
Date: Mon, 12 Aug 2024 17:48:54 +0000
Message-ID: <334190.patch.f731bde836e2@nixpkgs.nixlore.dev>
In-Reply-To: <334190@nixpkgs.nixlore.dev>
References: <334190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334190/commits/f731bde836e240868262b4ee723326a5d04a0493
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It imports pkg_resources in versions < 0.5.0.
---
 pkgs/development/python-modules/imageio-ffmpeg/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/imageio-ffmpeg/default.nix b/pkgs/development/python-modules/imageio-ffmpeg/default.nix
index 5c70706d8c40..91c62da402ad 100644
--- a/pkgs/development/python-modules/imageio-ffmpeg/default.nix
+++ b/pkgs/development/python-modules/imageio-ffmpeg/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   substituteAll,
   ffmpeg_4,
+  setuptools,
   python,
 }:
 
@@ -29,6 +30,8 @@ buildPythonPackage rec {
     sed -i '/setup_requires=\["pip>19"\]/d' setup.py
   '';
 
+  dependencies = [ setuptools ];
+
   checkPhase = ''
     runHook preCheck
 
