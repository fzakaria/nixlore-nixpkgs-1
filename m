From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rauthy: init
Date: Mon, 10 Mar 2025 19:53:48 +0000
Message-ID: <371091.c2711672838@nixpkgs.nixlore.dev>
In-Reply-To: <371091@nixpkgs.nixlore.dev>
References: <371091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371091#issuecomment-2711672838
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sanzoghenzo thanks for your interest in rauthy! Unfortunately we tried other alternatives as we couldn't get rauthy working for our use case, but I may pick up this PR again. In the meantime feel free continue this or start your own :)

I'd say the package is mostly solid, excluding the postgres/sqlx stuff there (using a newer rauthy version), and would be nice to upstream `0002-enable-vendored-feature-for-utoipa-swagger-ui.patch`. And the NixOS module needs more polishing.

You can also disable some optimizations to make the build quicker (IIRC it took around half as long and used much less RAM), but this impacts the binary size a little and possibly the performance of the app, that's why I didn't include it in the PR. Build time won't matter that much when it will be built by Hydra. The patch:
```diff
diff --git a/Cargo.toml b/Cargo.toml
index 20a700da..32ef9974 100644
--- a/Cargo.toml
+++ b/Cargo.toml
@@ -13,10 +13,11 @@ license = "Apache-2.0"
 panic = "abort"
 
 [profile.release]
-codegen-units = 1
-lto = true
+codegen-units = 16
+lto = false
 strip = true
 panic = "abort"
+opt-level = 2
 
 [patch.crates-io]
 #hiqlite = { git = "https://github.com/sebadob/hiqlite.git", branch = "optimized-migration-checks-in-writer", package = "hiqlite" }
```
