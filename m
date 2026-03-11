From: "Sh3Rm4n" <Sh3Rm4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: cargo-public-api: add `rustup` to `buildInputs`
Date: Wed, 11 Mar 2026 13:29:35 +0000
Message-ID: <407570.c4039225782@nixpkgs.nixlore.dev>
In-Reply-To: <407570@nixpkgs.nixlore.dev>
References: <407570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407570#issuecomment-4039225782
X-GitHub-Login: Sh3Rm4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have solved this issue for me by patching out the nightly toolchain selection via:
```patch
From c7066f1c09759e3b95d747e80e31c3b78e7fdcd2 Mon Sep 17 00:00:00 2001
From: Fabian Evers <f.evers@enqt.de>
Date: Wed, 11 Mar 2026 13:51:47 +0100
Subject: [PATCH] do not use nightly toolchain as fallback

---
 cargo-public-api/src/main.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/cargo-public-api/src/main.rs b/cargo-public-api/src/main.rs
index ff93146..ba9b793 100644
--- a/src/main.rs
+++ b/src/main.rs
@@ -573,7 +573,7 @@ fn resolve_toolchain(args: Args) -> ArgsAndToolchain {
                 "Warning: using the `{toolchain}` toolchain for gathering the public api is not possible, switching to `nightly`"
             );
         }
-        Some("nightly".to_owned())
+        None
     } else {
         None
     };
--
2.53.0
```
and using wrapProgram to set `RUSTC_BOOTSTRAP=1`, so that cargo-public-api can access `cargo` `-Z unstable-options`. It might be a hack, but it works for me.

overlay
```nix
        cargo-public-api = prev.cargo-public-api.overrideAttrs (old: {
          nativeBuildInputs =
            (old.nativeBuildInputs or [])
            ++ [
              prev.makeWrapper
            ];
          patches =
            (old.patches or [])
            ++ [
              # Use RUSTC_BOOTSTRAP instead of nightly to access unstable flags
              ./do-not-use-nightly-toolchain-as-fallback.patch
            ];

          # `-Z unstable-options` requires nightly toolchain
          postInstall =
            (old.postInstall or "")
            + ''
              wrapProgram $out/bin/cargo-public-api \
                --set RUSTC_BOOTSTRAP 1
            '';
        });
```
