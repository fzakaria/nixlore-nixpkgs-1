From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zathura: correctly read global configuration file at /etc/zathurarc
Date: Sat, 01 Feb 2025 19:52:09 +0000
Message-ID: <378620.patch.9e229c659693@nixpkgs.nixlore.dev>
In-Reply-To: <378620@nixpkgs.nixlore.dev>
References: <378620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378620/commits/9e229c659693a6e682149112eac92187d7daca75
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zathura made the sysconfdir, i.e. /etc, configurable in 0.5.10. The
default value of sysconfdir unfortunately uses prefix, so zathura would
search for the global config file at $out/etc/zathurarc where it can't
be created (without overriding the derivation):
https://github.com/pwmt/zathura/commit/213a2be033f5638cd085ff50c26ec46d96b089ae

All documentation on zathura claims that /etc/zathurarc is read (e.g.
the man pages installed with the package), so we should actually make
sure that the package behaves as advertised and restore the behavior of
pre 0.5.10.
---
 pkgs/applications/misc/zathura/core/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index b23e88761577..899e1ee92fba 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dconvert-icon=enabled"
     "-Dsynctex=enabled"
     "-Dtests=disabled"
+    # by default, zathura searches for zathurarc under $out/etc
+    "-Dsysconfdir=/etc"
     # Make sure tests are enabled for doCheck
     # (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
     (lib.mesonEnable "seccomp" stdenv.hostPlatform.isLinux)
