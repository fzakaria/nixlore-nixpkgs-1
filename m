From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] mingw-w64: allow Cygwin as a crt
Date: Thu, 07 Nov 2024 04:29:34 +0000
Message-ID: <354137.patch.573c420de7c4@nixpkgs.nixlore.dev>
In-Reply-To: <354137@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137/commits/573c420de7c44b44e49981edf2b80aafae17756e
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/mingw-w64/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index d490debcebb0..684d4bd3efee 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -10,6 +10,7 @@
 assert lib.assertOneOf "crt" crt [
   "msvcrt"
   "ucrt"
+  "cygwin"
 ];
 
 stdenv.mkDerivation {
