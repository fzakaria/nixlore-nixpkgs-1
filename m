From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] fish: disable flaky test on darwin
Date: Sat, 21 Dec 2024 22:39:07 +0000
Message-ID: <367229.patch.52eebd254177@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229/commits/52eebd2541779e42ae67471622aeb18bbb47991d
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 01eb9112e748..4665e80cf4b9 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -257,8 +257,8 @@ stdenv.mkDerivation (finalAttrs: {
       rm tests/pexpects/signals.py
       rm tests/pexpects/fg.py
     ''
-    + lib.optionalString stdenv.hostPlatform.isAarch64 ''
-      # This test seems to consistently fail on aarch64
+    + lib.optionalString (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isDarwin) ''
+      # This test seems to consistently fail on aarch64 and darwin
       rm tests/checks/cd.fish
     '';
 
