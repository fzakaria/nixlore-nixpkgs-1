From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssh: Add locale archive patch note
Date: Tue, 29 Apr 2025 13:27:12 +0000
Message-ID: <402820.patch.2b946599989e@nixpkgs.nixlore.dev>
In-Reply-To: <402820@nixpkgs.nixlore.dev>
References: <402820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402820/commits/2b946599989e011952ab41b84b3076f16ba564ba
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copied from b7af00b889a035738887ad9acedbe877a6146260
---
 pkgs/tools/networking/openssh/common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index e25993483f9d..63f377b38e9d 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -48,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
   inherit pname version src;
 
   patches = [
+    # Making openssh pass the LOCALE_ARCHIVE variable to the forked session processes,
+    # so the session 'bash' will receive the proper locale archive, and thus process
+    # UTF-8 properly.
     ./locale_archive.patch
 
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
