From: "Indy Ray" <arelius@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/33] rocmPackages: use wildcard when patching clr shebangs
Date: Sat, 10 Feb 2024 19:14:09 +0000
Message-ID: <287846.patch.f29675f0bf8d@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846/commits/f29675f0bf8dbe708406550bc0819d5bf0a5f5b0
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/clr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index e6a5d514c52f..07740156ef96 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -94,8 +94,8 @@ in stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    patchShebangs hipamd/*.sh
     patchShebangs hipamd/src
-    patchShebangs hipamd/download_libamhip64_v5.sh
 
     # We're not on Windows so these are never installed to hipcc...
     substituteInPlace hipamd/CMakeLists.txt \
