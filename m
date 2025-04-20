From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] libgpg-error: disable strictflexarrays3 hardening flag
Date: Sun, 20 Apr 2025 22:25:15 +0000
Message-ID: <400408.patch.79c3782ef848@nixpkgs.nixlore.dev>
In-Reply-To: <400408@nixpkgs.nixlore.dev>
References: <400408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400408/commits/79c3782ef848c05fea8a8c9ce351842f1e18ac78
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgpg-error/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libgpg-error/package.nix b/pkgs/by-name/li/libgpg-error/package.nix
index 140d15a2c380..562da12a0de7 100644
--- a/pkgs/by-name/li/libgpg-error/package.nix
+++ b/pkgs/by-name/li/libgpg-error/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (
       sed '/BUILD_TIMESTAMP=/s/=.*/=1970-01-01T00:01+0000/' -i ./configure
     '';
 
+    hardeningDisable = [ "strictflexarrays3" ];
+
     configureFlags = [
       # See https://dev.gnupg.org/T6257#164567
       "--enable-install-gpg-error-config"
