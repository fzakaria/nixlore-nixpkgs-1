From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] redumper: 655 -> 657
Date: Fri, 13 Dec 2024 04:51:23 +0000
Message-ID: <364796.patch.cf5ef623c094@nixpkgs.nixlore.dev>
In-Reply-To: <364796@nixpkgs.nixlore.dev>
References: <364796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364796/commits/cf5ef623c094d44bbe89e64402e6481d3f15261f
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index 8ba728182df5..19fb8c4a5ae5 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -9,13 +9,13 @@
 # redumper is using C++ modules, this requires latest C++20 compiler and build tools
 llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
   pname = "redumper";
-  version = "655";
+  version = "657";
 
   src = fetchFromGitHub {
     owner = "superg";
     repo = "redumper";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-z/T/CJEBXE8mwOAtnjB5bVkIuu0tJtwfn8Y2tTnFAfw=";
+    hash = "sha256-dkdG00nbnHSC8xC6540KJmTDnEohLQfHpvYzc5dS6tk=";
   };
 
   nativeBuildInputs = [
@@ -31,12 +31,6 @@ llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
     "-DREDUMPER_CLANG_LINK_OPTIONS=" # overrides the '-static' default
   ];
 
-  # Leads to: clang++: warning: argument unused during compilation: '-stdlib=libc++' [-Wunused-command-line-argument]
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'add_compile_options($<$<COMPILE_LANGUAGE:CXX>:-stdlib=libc++>)' ""
-  '';
-
   meta = {
     homepage = "https://github.com/superg/redumper";
     description = "Low level CD dumper utility";
