From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix compilation to static hosts
Date: Sun, 29 Jun 2025 05:21:29 +0000
Message-ID: <420469.c3016320041@nixpkgs.nixlore.dev>
In-Reply-To: <420469@nixpkgs.nixlore.dev>
References: <420469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420469#issuecomment-3016320041
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that the following patch fixes it:
```patch
diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 34c54449be3d..a38134d02152 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -144,8 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
       openssl
     ]
     ++ lib.optional (!stdenv.hostPlatform.isDarwin) hostname
-    ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) softhsm
-    ++ lib.optional (!stdenv.buildPlatform.isStatic) libredirect.hook;
+    ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) softhsm;
 
   preCheck =
     lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -164,6 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
       # invoked directly and those invoked by the "remote" session
       cat > ~/.ssh/environment.base <<EOF
       NIX_REDIRECTS=/etc/passwd=$DUMMY_PASSWD
+      ${lib.optionalString (!stdenv.buildPlatform.isStatic) "LD_PRELOAD=${libredirect}/lib/libredirect.so"}
       EOF
 
       # use an ssh environment file to ensure environment is set
```
