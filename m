From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre2: patch shebang
Date: Tue, 09 Jan 2024 02:19:38 +0000
Message-ID: <271486.c1882201295@nixpkgs.nixlore.dev>
In-Reply-To: <271486@nixpkgs.nixlore.dev>
References: <271486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271486#issuecomment-1882201295
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shows `dontPatchShebangs` is set to `1` for `pcre2`, I suppose it's related to bootstrapping, cc  @dasJ who last touch this part of code.
```
--- a/pkgs/development/libraries/pcre2/default.nix
+++ b/pkgs/development/libraries/pcre2/default.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation rec {

   outputs = [ "bin" "dev" "out" "doc" "man" "devdoc" ];

+  preUnpack = ''
+    echo $dontPatchShebangs
+    exit 1
+  '';
+
   postFixup = ''
     moveToOutput bin/pcre2-config "$dev"
   '';
```
