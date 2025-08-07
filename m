From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.11.9 -> 0.13.2
Date: Thu, 07 Aug 2025 16:56:03 +0000
Message-ID: <423662.c3165029212@nixpkgs.nixlore.dev>
In-Reply-To: <423662@nixpkgs.nixlore.dev>
References: <423662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423662#issuecomment-3165029212
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub won't let me write a suggestion in the first lines in the review, I'll just write the diff below.
Updated to 0.13.2, fd is now a runtime dependency.

```diff
diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
index 5661b1eb5534..16fc57a7ef2c 100644
--- a/pkgs/by-name/te/television/package.nix
+++ b/pkgs/by-name/te/television/package.nix
@@ -2,26 +2,31 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  makeWrapper,
+  fd,
   testers,
   television,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "television";
-  version = "0.12.4";
+  version = "0.13.2";
 
   src = fetchFromGitHub {
     owner = "alexpasmantier";
     repo = "television";
     tag = finalAttrs.version;
-    hash = "sha256-J4z0QKw4P2auIbp6SU+XsA/hCJJCN5WUIVwZJAICSrs=";
+    hash = "sha256-Ur6UTd3XsI2ZyVboQA9r3WDkl7hd1wQ0NCgTlYFF/C0=";
   };
 
-  postPatch = ''
-    substituteInPlace tests/common/mod.rs --replace-fail './target/debug/tv' '${rustPlatform.cargoInstallHook.targetSubdirectory}/tv'
-  '';
+  cargoHash = "sha256-LfaYRrJ4ZXoNVDsI650t+A7mWB9+2+znATp+mqDwTiE=";
+
+  nativeBuildInputs = [ makeWrapper ];
 
-  cargoHash = "sha256-ASJ3QXe4AqEtTdezwWvWvTIdKazQv+1Hr9gcjG6HcsE=";
+  postInstall = ''
+    wrapProgram $out/bin/tv \
+      --prefix PATH : ${lib.makeBinPath [ fd ]}
+  '';
 
   doCheck = false;
 

```

Thank you for making the PR =)
