From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanovna-saver: Add qt6.qtwayland on Linux
Date: Mon, 24 Jun 2024 00:32:13 +0000
Message-ID: <322067.patch.796f86d23dfe@nixpkgs.nixlore.dev>
In-Reply-To: <322067@nixpkgs.nixlore.dev>
References: <322067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322067/commits/796f86d23dfe22aa6270e4534095d31eca6a1fa3
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add qtwayland to buildInputs on Linux as described in the manual[1].

Qt using Wayland backend allows fractional scaling desktops to render
the text and images crisply.

[1]: https://nixos.org/manual/nixpkgs/unstable/#qt-default-nix
---
 .../science/electronics/nanovna-saver/default.nix            | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/nanovna-saver/default.nix b/pkgs/applications/science/electronics/nanovna-saver/default.nix
index dd58794ed182..9df1859495e8 100644
--- a/pkgs/applications/science/electronics/nanovna-saver/default.nix
+++ b/pkgs/applications/science/electronics/nanovna-saver/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3,
   fetchFromGitHub,
   qt6,
@@ -15,11 +16,13 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "sha256-lL6n3hcsIbLmrRKPi/ckWW2XUAtmBqvMSplkWOF4VKQ=";
   };
 
-   nativeBuildInputs = [
+  nativeBuildInputs = [
     qt6.wrapQtAppsHook
     qt6.qtbase
   ];
 
+  buildInputs = lib.optional stdenv.isLinux qt6.qtwayland;
+
   propagatedBuildInputs = with python3.pkgs; [
     cython
     scipy
