From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Sun, 29 Dec 2024 22:47:58 +0000
Message-ID: <357946.c2564857902@nixpkgs.nixlore.dev>
In-Reply-To: <357946@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#issuecomment-2564857902
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix Darwin build:
```diff
diff --git a/pkgs/by-name/ph/phase/package.nix b/pkgs/by-name/ph/phase/package.nix
index a1f7b0be7256..e813dfba117f 100644
--- a/pkgs/by-name/ph/phase/package.nix
+++ b/pkgs/by-name/ph/phase/package.nix
@@ -41,6 +41,7 @@ let
   runtimeDeps = [
     stdenv.cc.cc.lib
     zlib
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
     glibc
   ];
 in
@@ -56,6 +57,7 @@ stdenv.mkDerivation {
     unzip
     installShellFiles
     makeWrapper
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook # This will automatically fix library references
   ];
```
