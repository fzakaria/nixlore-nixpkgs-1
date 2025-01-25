From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: 5.3.0 -> 6.0.1
Date: Sat, 25 Jan 2025 06:39:35 +0000
Message-ID: <361181.c2613811463@nixpkgs.nixlore.dev>
In-Reply-To: <361181@nixpkgs.nixlore.dev>
References: <361181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361181#issuecomment-2613811463
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@centromere 

Using the proposed workaround at https://github.com/NixOS/nixpkgs/issues/376590 and updating the output hash for xdelta3 (to trigger a rebuild), I'm able to start compiling lighthouse. However, it doesn't build since a patch does not apply anymore:

```bash
lighthouse> applying patch /nix/store/5ij17ifa0n11jlmqlw2908rybywnk9vy-fix-dep-lazy_static.patch
lighthouse> can't find file to patch at input line 5
lighthouse> Perhaps you used the wrong -p or --strip option?
lighthouse> The text leading up to this was:
lighthouse> --------------------------
lighthouse> |diff --git a/common/lighthouse_metrics/Cargo.toml b/common/lighthouse_metrics/Cargo.toml
lighthouse> |index fe966f4a9..f4153fec2 100644
lighthouse> |--- a/common/lighthouse_metrics/Cargo.toml
lighthouse> |+++ b/common/lighthouse_metrics/Cargo.toml
lighthouse> --------------------------
lighthouse> File to patch:
lighthouse> Skip this patch? [y]
lighthouse> Skipping patch.
lighthouse> 1 out of 1 hunk ignored
error: builder for '/nix/store/bkj2nadpp8dcfwddixbzks2fjjni8zak-lighthouse-6.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > --------------------------
       > |diff --git a/common/lighthouse_metrics/Cargo.toml b/common/lighthouse_metrics/Cargo.toml
       > |index fe966f4a9..f4153fec2 100644
       > |--- a/common/lighthouse_metrics/Cargo.toml
       > |+++ b/common/lighthouse_metrics/Cargo.toml
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       For full logs, run 'nix log /nix/store/bkj2nadpp8dcfwddixbzks2fjjni8zak-lighthouse-6.0.0.drv'.
```

While we wait for https://github.com/NixOS/nixpkgs/issues/376590 to evolve, could you maybe already look into the patching issue? Thanks.

FYI, my hash looks like this:

```diff
diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
index e132d02bd94f..14a7e38499ac 100644
--- a/pkgs/applications/blockchains/lighthouse/default.nix
+++ b/pkgs/applications/blockchains/lighthouse/default.nix
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage rec {
       "libmdbx-0.1.4" = "sha256-ONp4uPkVCN84MObjXorCZuSjnM6uFSMXK1vdJiX074o=";
       "lmdb-rkv-0.14.0" = "sha256-sxmguwqqcyOlfXOZogVz1OLxfJPo+Q0+UjkROkbbOCk=";
       "quick-protobuf-0.8.1" = "sha256-dgePLYCeoEZz5DGaLifhf3gEIPaL7XB0QT9wRKY8LJg=";
-      "xdelta3-0.1.5" = "sha256-3ZZ2SDaOT8IOymgJaBCh9GNU5wpYgZnb51kN5sMsFLk=";
+      "xdelta3-0.1.5" = "sha256-P7Ik6m8g/gosoIHD+mEcNM5jT9giUst1lA/kqOrNe00=";
     };
   };
```
