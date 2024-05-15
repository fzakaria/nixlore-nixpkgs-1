From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moneydance: 2023.3_5064 -> 2024.1_5118
Date: Wed, 15 May 2024 16:12:42 +0000
Message-ID: <306372.c2112953677@nixpkgs.nixlore.dev>
In-Reply-To: <306372@nixpkgs.nixlore.dev>
References: <306372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306372#issuecomment-2112953677
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaghavSood -- evidently, on Darwin, the openjdk22 package evaluates to pkgs/development/compilers/zulu/22.nix rather than the openjdk22 expression from pkgs/development/compilers/openjdk/22.nix

Let's fix it in a hacky way:

```diff
diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
index 0c86365380f4..11803fc7845e 100644
--- a/pkgs/by-name/mo/moneydance/package.nix
+++ b/pkgs/by-name/mo/moneydance/package.nix
@@ -1,10 +1,10 @@
 { lib, stdenv, fetchzip, makeWrapper, openjdk22, openjfx22, jvmFlags ? [ ] }:
 let
   openjfx = openjfx22;
+  openjfxAvailable = !stdenv.isDarwin;
   jdk = openjdk22.override {
     enableJavaFX = true;
-    inherit openjfx;
-  };
+  } // lib.optionalAttrs openjfxAvailable { inherit openjfx; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "moneydance";
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   };

   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jdk openjfx ];
+  buildInputs = [ jdk ] ++ lib.optionals openjfxAvailable [ openjfx ];

   # Note the double escaping in the call to makeWrapper. The escapeShellArgs
   # call quotes each element of the flags list as a word[1] and returns a
```

But we get another error:

```
trying https://cdn.azul.com/zulu/bin/zulu22.28.91-ca-fx-jdk22.0.0-macosx_aarch64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  275M  100  275M    0     0  49.1M      0  0:00:05  0:00:05 --:--:-- 54.3M
error: hash mismatch in fixed-output derivation '/nix/store/x4dl5y9010hrjyr12j0h8h26nig1gf0w-zulu22.28.91-ca-fx-jdk22.0.0-macosx_aarch64.tar.gz.drv':
         specified: sha256-o0VkWB4+PzBmNNWy+FZlyjTgukBTe6owfydb3YNfEE0=
            got:    sha256-256UP6MtUReQYqCKVt0ThN9BVDyKLAMXQTdpcDB9t24=
```

So there is more awry in the Java-on-MacOS than just this.
