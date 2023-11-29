From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 23.08.1 -> 23.11
Date: Wed, 29 Nov 2023 21:54:36 +0000
Message-ID: <270897.c1832761324@nixpkgs.nixlore.dev>
In-Reply-To: <270897@nixpkgs.nixlore.dev>
References: <270897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270897#issuecomment-1832761324
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [CI for x86_64 is failing](https://logs.ofborg.org/?key=nixos/nixpkgs.270897&attempt_id=731b108b-0c34-46df-ae67-1ae72aeb0d41) because of:

```
cc ccan/ccan/fdpass/fdpass.c
ccan/ccan/fdpass/fdpass.c:16:8: error: variable length array folded to constant array as an extension [-Werror,-Wgnu-folding-constant]
                char buf[CMSG_SPACE(sizeof(fd))];
                     ^
ccan/ccan/fdpass/fdpass.c:53:8: error: variable length array folded to constant array as an extension [-Werror,-Wgnu-folding-constant]
                char buf[CMSG_SPACE(sizeof(fd))];
```

1. Can you please fix the issue by applying the following patch?

``` patch
diff --git a/pkgs/applications/blockchains/clightning/default.nix b/pkgs/applications/blockchains/clightning/default.nix
index c1f06de0f1cb..d4fa4c68fe26 100644
--- a/pkgs/applications/blockchains/clightning/default.nix
+++ b/pkgs/applications/blockchains/clightning/default.nix
@@ -57,6 +57,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # workaround for build issue, happens only x86_64-darwin, not aarch64-darwin
+  # ccan/ccan/fdpass/fdpass.c:16:8: error: variable length array folded to constant array as an extension [-Werror,-Wgnu-folding-constant]
+  #                 char buf[CMSG_SPACE(sizeof(fd))];
+  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.isDarwin && stdenv.isx86_64) "-Wno-error=gnu-folding-constant";
+
   meta = with lib; {
     description = "A Bitcoin Lightning Network implementation in C";
     longDescription = ''
```

2. Can you please report the issue upstream?

I tried aarch64_darwin locally and this one went fine, so no changes needed there.
