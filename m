From: "Matt Provost" <mattprovost6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxc: fix postInstall substitutions
Date: Sun, 05 Jan 2025 03:44:24 +0000
Message-ID: <371051.patch.ff9544674211@nixpkgs.nixlore.dev>
In-Reply-To: <371051@nixpkgs.nixlore.dev>
References: <371051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371051/commits/ff954467421138f49099159d6dac15aef18595c7
X-GitHub-Login: BSFishy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matt Provost <mattprovost6@gmail.com>
---
 pkgs/by-name/lx/lxc/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/lx/lxc/package.nix b/pkgs/by-name/lx/lxc/package.nix
index 51fb25e446df..88a90b197a1b 100644
--- a/pkgs/by-name/lx/lxc/package.nix
+++ b/pkgs/by-name/lx/lxc/package.nix
@@ -69,14 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     substituteInPlace $out/etc/lxc/lxc --replace-fail "$out/etc/lxc" "/etc/lxc"
     substituteInPlace $out/libexec/lxc/lxc-net --replace-fail "$out/etc/lxc" "/etc/lxc"
-
-    substituteInPlace $out/share/lxc/templates/lxc-download --replace-fail "$out/share" "/run/current-system/sw/share"
-    substituteInPlace $out/share/lxc/templates/lxc-local --replace-fail "$out/share" "/run/current-system/sw/share"
-    substituteInPlace $out/share/lxc/templates/lxc-oci --replace-fail "$out/share" "/run/current-system/sw/share"
-
-    substituteInPlace $out/share/lxc/config/common.conf --replace-fail "$out/share" "/run/current-system/sw/share"
-    substituteInPlace $out/share/lxc/config/userns.conf --replace-fail "$out/share" "/run/current-system/sw/share"
-    substituteInPlace $out/share/lxc/config/oci.common.conf --replace-fail "$out/share" "/run/current-system/sw/share"
   '';
 
   enableParallelBuilding = true;
