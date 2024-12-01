From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitra: Init at 3.9.0
Date: Sun, 01 Dec 2024 11:03:37 +0000
Message-ID: <356298.rc1864831791@nixpkgs.nixlore.dev>
In-Reply-To: <356298.rc1857331473@nixpkgs.nixlore.dev>
References: <356298@nixpkgs.nixlore.dev> <356298.rc1857331473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356298#discussion_r1864831791
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mitra/package.nix b/pkgs/by-name/mi/mitra/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    };
> +  };
> +
> +  # MEMO: mitra v3.9.0 tests failed with cargo option, "--offline"
> +  doCheck = false;
> +
> +  RUSTFLAGS = [
> +    # MEMO: mitra use ammonia crate with unstable rustc flag

I changed as:
```diff

--- a/pkgs/by-name/mi/mitra/package.nix
+++ b/pkgs/by-name/mi/mitra/package.nix
@@ -22,10 +22,12 @@ rustPlatform.buildRustPackage rec {
   # MEMO: mitra v3.9.0 tests failed with cargo option, "--offline"
   doCheck = false;
 
-  RUSTFLAGS = [
-    # MEMO: mitra use ammonia crate with unstable rustc flag
-    "--cfg=ammonia_unstable"
-  ];
+  #RUSTFLAGS = [
+  #  # MEMO: mitra use ammonia crate with unstable rustc flag
+  #  "--cfg=ammonia_unstable"
+  #];
+
+  env.RUSTC_BOOTSTRAP = "1";
 
   buildFeatures = [
     "production"
```

But there is still same errors:
https://gist.github.com/haruki7049/a58432fd40c99536aa53de3a27dc9f64#file-err-log

Therefore I think that the `env.RUSTC_BOOTSTRAP` has no effects.
