From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-openssl: init at 1.2.0
Date: Wed, 03 Apr 2024 09:08:51 +0000
Message-ID: <299626.r1976099080@nixpkgs.nixlore.dev>
In-Reply-To: <299626@nixpkgs.nixlore.dev>
References: <299626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299626#pullrequestreview-1976099080
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please use a recursive attribute set instead of finalAttrs and reformat afterwards. See the attached patch for reference. Otherwise LGTM.

```diff
diff --git a/pkgs/by-name/tp/tpm2-openssl/package.nix b/pkgs/by-name/tp/tpm2-openssl/package.nix
index a3cce7058653..1a0d6454a3e2 100644
--- a/pkgs/by-name/tp/tpm2-openssl/package.nix
+++ b/pkgs/by-name/tp/tpm2-openssl/package.nix
@@ -6,16 +6,16 @@
 , pkg-config
 , openssl
 , tpm2-tss
-,
 }:
-stdenv.mkDerivation (
-  finalAttrs: {
+
+stdenv.mkDerivation rec {
     pname = "tpm2-openssl";
     version = "1.2.0";
+
     src = fetchFromGitHub {
       owner = "tpm2-software";
       repo = "tpm2-openssl";
-      rev = finalAttrs.version;
+      rev = version;
       hash = "sha256-mZ4Z/GxJFwwfyFd1SAiVlQqOjkFSzsZePeuEZtq8Mcg=";
     };
 
@@ -37,7 +37,7 @@ stdenv.mkDerivation (
     '';
 
     prePatch = ''
-      echo ${finalAttrs.version} > VERSION
+      echo ${version} > VERSION
     '';
 
     meta = with lib; {
@@ -47,5 +47,4 @@ stdenv.mkDerivation (
       maintainers = with maintainers; [ stv0g ];
       platforms = platforms.linux;
     };
-  }
-)
+}
```
