From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swtpm: fixup darwin builds
Date: Sun, 26 Jan 2025 23:22:38 +0000
Message-ID: <377160.patch.da864ab387b3@nixpkgs.nixlore.dev>
In-Reply-To: <377160@nixpkgs.nixlore.dev>
References: <377160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377160/commits/da864ab387b3b5d1682dd96bca7f0ef0dcedaab8
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swtpm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
index 55b82abe0335..3b3246aa689a 100644
--- a/pkgs/by-name/sw/swtpm/package.nix
+++ b/pkgs/by-name/sw/swtpm/package.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     # stat: invalid option -- '%'
     # This is caused by the stat program not being the BSD version,
     # as is expected by the test
-    substituteInPlace tests/common --replace \
+    substituteInPlace tests/common tests/sed-inplace --replace \
         'if [[ "$(uname -s)" =~ (Linux|CYGWIN_NT-) ]]; then' \
         'if [[ "$(uname -s)" =~ (Linux|Darwin|CYGWIN_NT-) ]]; then'
 
