From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passt: enable debug info
Date: Sat, 26 Apr 2025 08:26:20 +0000
Message-ID: <401971.patch.3ca21ca654de@nixpkgs.nixlore.dev>
In-Reply-To: <401971@nixpkgs.nixlore.dev>
References: <401971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401971/commits/3ca21ca654de4fc3022afb500d3b4e38b08bd3e7
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/passt/package.nix b/pkgs/by-name/pa/passt/package.nix
index 651ec40b198f..50acc192edcb 100644
--- a/pkgs/by-name/pa/passt/package.nix
+++ b/pkgs/by-name/pa/passt/package.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-IE0BMM24lrl5NHeQGkAZZVwmAsvkhDN64pARdEiOM6s=";
   };
 
+  separateDebugInfo = true;
+
   postPatch = ''
     substituteInPlace Makefile --replace-fail \
       'PAGE_SIZE=$(shell getconf PAGE_SIZE)' \
