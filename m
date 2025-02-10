From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nilearn: fix tests
Date: Mon, 10 Feb 2025 01:59:42 +0000
Message-ID: <380787.patch.54f57c4f2612@nixpkgs.nixlore.dev>
In-Reply-To: <380787@nixpkgs.nixlore.dev>
References: <380787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380787/commits/54f57c4f26128e7dcba3701a8ca7721e9bfdfa4d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's easier to remove addopts than to package pytest-reporter-html1 in
order to fix

    error: unrecognized arguments: --template=maint_tools/templates/index.html
---
 pkgs/development/python-modules/nilearn/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
index 63a3fd62c2f3..aea9756f779c 100644
--- a/pkgs/development/python-modules/nilearn/default.nix
+++ b/pkgs/development/python-modules/nilearn/default.nix
@@ -28,6 +28,10 @@ buildPythonPackage rec {
     hash = "sha256-oB3wj8bI3tPNb7eiEWNGA61Gpt94BQS20FIiwuepcv4=";
   };
 
+  postPatch = ''
+    sed -i "/addopts =/d" pyproject.toml
+  '';
+
   nativeBuildInputs = [ hatch-vcs ];
 
   nativeCheckInputs = [ pytestCheckHook ];
