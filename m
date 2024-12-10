From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] cvs: fetch up to date version of the debian patchset
Date: Tue, 10 Dec 2024 23:09:58 +0000
Message-ID: <364035.r2493882629@nixpkgs.nixlore.dev>
In-Reply-To: <364035@nixpkgs.nixlore.dev>
References: <364035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364035#pullrequestreview-2493882629
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good. can remove the `NIX_CFLAGS_COMPILE` too.
```diff
diff --git a/pkgs/by-name/cv/cvs/package.nix b/pkgs/by-name/cv/cvs/package.nix
index a7a6638a55ce..9f59f06d97c5 100644
--- a/pkgs/by-name/cv/cvs/package.nix
+++ b/pkgs/by-name/cv/cvs/package.nix
@@ -49,10 +49,6 @@ stdenv.mkDerivation rec {
     "cvs_LDFLAGS="
   ];
 
-  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.cc.isClang) {
-    NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
-  };
-
   doCheck = false; # fails 1 of 1 tests
 
   meta = with lib; {
```

built on aarch64-darwin.

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
