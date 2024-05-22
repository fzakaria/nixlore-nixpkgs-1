From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flutterVersions.stable: pin to flutterVersions.v3_19
Date: Wed, 22 May 2024 15:41:59 +0000
Message-ID: <313711.patch.9aaaf63ad691@nixpkgs.nixlore.dev>
In-Reply-To: <313711@nixpkgs.nixlore.dev>
References: <313711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313711/commits/9aaaf63ad691eb2b3ff0f40529e0e9d8f941061a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 6d2d90466033..ff0ebeb4a908 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -67,6 +67,7 @@ let
     (builtins.readDir ./versions);
 in
 flutterVersions // {
-  stable = flutterVersions.${lib.last (lib.naturalSort (builtins.attrNames flutterVersions))};
+  latest = flutterVersions.${lib.last (lib.naturalSort (builtins.attrNames flutterVersions))};
+  stable = flutterVersions.v3_19;
   inherit wrapFlutter mkFlutter;
 }
