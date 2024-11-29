From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-completion: hack around a release bug impacting BSDs
Date: Fri, 29 Nov 2024 04:36:29 +0000
Message-ID: <360045.patch.801174a20057@nixpkgs.nixlore.dev>
In-Reply-To: <360045@nixpkgs.nixlore.dev>
References: <360045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360045/commits/801174a20057d252f7820298ba07543738b99f02
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/scop/bash-completion/issues/1282
---
 pkgs/by-name/ba/bash-completion/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ba/bash-completion/package.nix b/pkgs/by-name/ba/bash-completion/package.nix
index 6408f0610ff6..40d4c564ff9e 100644
--- a/pkgs/by-name/ba/bash-completion/package.nix
+++ b/pkgs/by-name/ba/bash-completion/package.nix
@@ -61,6 +61,9 @@ stdenv.mkDerivation rec {
 
   prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     sed -i -e 's/readlink -f/readlink/g' bash_completion completions/*
+  '' + lib.optionalString stdenv.hostPlatform.isFreeBSD ''
+    # please remove this next release!
+    touch completions/{pkg_delete,freebsd-update,kldload,kldunload,portinstall,portsnap,portupgrade}
   '';
 
   meta = with lib; {
