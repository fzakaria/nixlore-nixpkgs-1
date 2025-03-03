From: "nayeko" <nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunshine: fix placeholder values in sunshine.desktop
Date: Mon, 03 Mar 2025 11:09:49 +0000
Message-ID: <386679.patch.9adbf46183e1@nixpkgs.nixlore.dev>
In-Reply-To: <386679@nixpkgs.nixlore.dev>
References: <386679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386679/commits/9adbf46183e131fe9248ae53405c57b107f36af8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6bd43399d5eaf33535a8c5fe93af75db26f001f6)
---
 pkgs/by-name/su/sunshine/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index c2b833f42300..286641a1ce86 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -191,6 +191,8 @@ stdenv'.mkDerivation rec {
     substituteInPlace packaging/linux/sunshine.desktop \
       --subst-var-by PROJECT_NAME 'Sunshine' \
       --subst-var-by PROJECT_DESCRIPTION 'Self-hosted game stream host for Moonlight' \
+      --subst-var-by SUNSHINE_DESKTOP_ICON 'sunshine' \
+      --subst-var-by CMAKE_INSTALL_FULL_DATAROOTDIR "$out/share" \
       --replace-fail '/usr/bin/env systemctl start --u sunshine' 'sunshine'
 
     substituteInPlace packaging/linux/sunshine.service.in \
