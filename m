From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson/setup-hook.sh: make build directory configurable
Date: Mon, 21 Oct 2024 16:22:59 +0000
Message-ID: <342868.c2427146260@nixpkgs.nixlore.dev>
In-Reply-To: <342868@nixpkgs.nixlore.dev>
References: <342868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342868#issuecomment-2427146260
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this with 

```diff
diff --git a/pkgs/development/libraries/frozen/default.nix b/pkgs/development/libraries/frozen/default.nix
index 26c47617c1f6..2681c377977b 100644
--- a/pkgs/development/libraries/frozen/default.nix
+++ b/pkgs/development/libraries/frozen/default.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation rec {

   nativeBuildInputs = [ meson ninja ];

+  preHook = "set -x";
+
+  mesonBuildDir = "asdf";
+
   # frozen has a simple Makefile and a GN BUILD file as building scripts.
   # Since it has only two source files, the best course of action to support
   # cross compilation is to create a small meson.build file.
```
