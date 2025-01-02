From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobilizon: fix internal version
Date: Thu, 02 Jan 2025 21:10:39 +0000
Message-ID: <370380.patch.27d2f14c9b95@nixpkgs.nixlore.dev>
In-Reply-To: <370380@nixpkgs.nixlore.dev>
References: <370380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370380/commits/27d2f14c9b958a2658f0a5f25a0221ed429ec1a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c43f705d0e60dbd6cc807b928f48d4c5072cd9a)
---
 pkgs/servers/mobilizon/0001-fix-version.patch | 13 +++++++++++++
 pkgs/servers/mobilizon/default.nix            |  5 +++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/servers/mobilizon/0001-fix-version.patch

diff --git a/pkgs/servers/mobilizon/0001-fix-version.patch b/pkgs/servers/mobilizon/0001-fix-version.patch
new file mode 100644
index 000000000000..da4d8f436a52
--- /dev/null
+++ b/pkgs/servers/mobilizon/0001-fix-version.patch
@@ -0,0 +1,13 @@
+diff --git a/mix.exs b/mix.exs
+index 8338abf8..883e6987 100644
+--- a/mix.exs
++++ b/mix.exs
+@@ -1,7 +1,7 @@
+ defmodule Mobilizon.Mixfile do
+   use Mix.Project
+ 
+-  @version "5.1.0"
++  @version "5.1.1"
+ 
+   def project do
+     [
diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
index a007a30f6f26..efd40acbfeef 100644
--- a/pkgs/servers/mobilizon/default.nix
+++ b/pkgs/servers/mobilizon/default.nix
@@ -19,6 +19,11 @@ in
 mixRelease rec {
   inherit (common) pname version src;
 
+  # Version 5.1.1 failed to bump their internal package version,
+  # which causes issues with static file serving in the NixOS module.
+  # See https://github.com/NixOS/nixpkgs/pull/370277
+  patches = [ ./0001-fix-version.patch ];
+
   nativeBuildInputs = [
     git
     cmake
