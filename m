From: "debling" <debling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior3: 3.0.2 -> 3.1.0
Date: Sun, 04 Aug 2024 21:30:02 +0000
Message-ID: <331377.c2267702941@nixpkgs.nixlore.dev>
In-Reply-To: <331377@nixpkgs.nixlore.dev>
References: <331377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331377#issuecomment-2267702941
X-GitHub-Login: debling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taskwarrior [v3.1.0](https://github.com/GothenburgBitFactory/taskwarrior/releases/tag/v3.1.0) launched today, could it be bumped to this version instead of an unstable one?

I tested on nix-darwin (aarch64-darwin), and it works the same way, since the patch you mentioned is in the 3.1.0 release. For testing, I only had to bump the commit rev and the hashes, below are the modifications:

```diff
diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 508ea5a31..4632ffe60 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -15,12 +15,12 @@
 }:
 stdenv.mkDerivation rec {
   pname = "taskwarrior";
-  version = "3.0.2-unstable-2024-07-29";
+  version = "3.1.0";
   src = fetchFromGitHub {
     owner = "GothenburgBitFactory";
     repo = "taskwarrior";
-    rev = "70714e8ca06ac66962c527a86fc23addef76d35a";
-    hash = "sha256-Zxex9+USC8tGbfNgYjqdXH8/JXgsVEguUYGK8te3EtU=";
+    rev = "v3.1.0";
+    hash = "sha256-iKpOExj1xM9rU/rIcOLLKMrZrAfz7y9X2kt2CjfMOOQ=";
     fetchSubmodules = true;
   };
 
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     name = "${pname}-${version}-cargo-deps";
     inherit src;
     sourceRoot = src.name;
-    hash = "sha256-UTq1PgMDgMSOAzJRUt/3q+z39TwLPpH6XoMG8yZQVgo=";
+    hash = "sha256-L+hYYKXSOG4XYdexLMG3wdA7st+A9Wk9muzipSNjxrA=";
   };
   cargoRoot = "./";
   preConfigure = ''
```
