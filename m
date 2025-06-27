From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: fix compilation to static hosts
Date: Fri, 27 Jun 2025 08:34:03 +0000
Message-ID: <420469.patch.38f9392f8c22@nixpkgs.nixlore.dev>
In-Reply-To: <420469@nixpkgs.nixlore.dev>
References: <420469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420469/commits/38f9392f8c22514819c2659f6f0e3809a778de6b
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index d963d43c13b7..fac0da41d2cf 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -163,7 +163,9 @@ stdenv.mkDerivation (finalAttrs: {
       # invoked directly and those invoked by the "remote" session
       cat > ~/.ssh/environment.base <<EOF
       NIX_REDIRECTS=/etc/passwd=$DUMMY_PASSWD
-      LD_PRELOAD=${libredirect}/lib/libredirect.so
+      ${lib.optionalString (
+        !stdenv.buildPlatform.isStatic
+      ) "LD_PRELOAD=${libredirect}/lib/libredirect.so"}
       EOF
 
       # use an ssh environment file to ensure environment is set
