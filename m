From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygame-ce: relax meson-python version requirement
Date: Sun, 09 Feb 2025 00:33:33 +0000
Message-ID: <380502.patch.0426ae1df716@nixpkgs.nixlore.dev>
In-Reply-To: <380502@nixpkgs.nixlore.dev>
References: <380502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380502/commits/0426ae1df716bfb811eabacd00677d666b3e134c
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed since python3Packages.meson-python has been updated to 0.17.1.

Resolves #380501.
---
 pkgs/development/python-modules/pygame-ce/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
index 134aec2cb952..470ece383353 100644
--- a/pkgs/development/python-modules/pygame-ce/default.nix
+++ b/pkgs/development/python-modules/pygame-ce/default.nix
@@ -70,6 +70,7 @@ buildPythonPackage rec {
       # cython was pinned to fix windows build hangs (pygame-community/pygame-ce/pull/3015)
       substituteInPlace pyproject.toml \
         --replace-fail '"meson<=1.5.1",' '"meson",' \
+        --replace-fail '"meson-python<=0.16.0",' '"meson-python",' \
         --replace-fail '"ninja<=1.11.1.1",' "" \
         --replace-fail '"cython<=3.0.11",' '"cython",' \
         --replace-fail '"sphinx<=7.2.6",' ""
