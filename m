From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] cpptrace: 0.7.4 -> 0.7.5
Date: Mon, 23 Dec 2024 11:23:03 +0000
Message-ID: <367612.patch.2c0020ab6567@nixpkgs.nixlore.dev>
In-Reply-To: <367612@nixpkgs.nixlore.dev>
References: <367612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367612/commits/2c0020ab6567ba13ed15202bea2ee25836195add
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpptrace/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cp/cpptrace/package.nix b/pkgs/by-name/cp/cpptrace/package.nix
index ba7981e520a3..a38bb2ffb145 100644
--- a/pkgs/by-name/cp/cpptrace/package.nix
+++ b/pkgs/by-name/cp/cpptrace/package.nix
@@ -14,22 +14,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cpptrace";
-  version = "0.7.4";
+  version = "0.7.5";
 
   src = fetchFromGitHub {
     owner = "jeremy-rifkin";
     repo = "cpptrace";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JBgus66duh+a8Cr1NubNsMHE7CP13uML8DTgXW9jwIc=";
+    hash = "sha256-2rDyH9vo47tbqqZrTupAOrMySj4IGKeWX8HBTGjFf+g=";
   };
 
-  postPatch = ''
-    # https://www.github.com/jeremy-rifkin/cpptrace/pull/196
-    substituteInPlace test/unit/stacktrace.cpp --replace-fail \
-        "#define CPPTRACE_FORCE_INLINE [[gnu::always_inline]]" \
-        "#define CPPTRACE_FORCE_INLINE [[gnu::always_inline]] static"
-  '';
-
   nativeBuildInputs = [
     cmake
     pkg-config
