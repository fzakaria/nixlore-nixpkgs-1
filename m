From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python312Packages.typer: fix darwin build
Date: Tue, 15 Oct 2024 16:46:43 +0000
Message-ID: <348827.patch.f0697b9ba3a9@nixpkgs.nixlore.dev>
In-Reply-To: <348827@nixpkgs.nixlore.dev>
References: <348827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348827/commits/f0697b9ba3a993f4f2e5d238c7a30c942318145b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checks require `ps` for darwin so add procps to nativeCheckInputs
---
 pkgs/development/python-modules/typer/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index 18da08e71569..3c92fb408ecf 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -6,6 +6,7 @@
   coverage,
   fetchPypi,
   pdm-backend,
+  procps,
   pytest-sugar,
   pytest-xdist,
   pytestCheckHook,
@@ -48,6 +49,8 @@ buildPythonPackage rec {
     pytest-sugar
     pytest-xdist
     pytestCheckHook
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    procps
   ];
 
   preCheck = ''
