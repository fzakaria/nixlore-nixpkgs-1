From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Tue, 17 Jun 2025 19:10:36 +0000
Message-ID: <416177.c2981548409@nixpkgs.nixlore.dev>
In-Reply-To: <416177@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#issuecomment-2981548409
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news! This patch fixes the SIGSEGV crashes in the unit tests for me on `x86_64-linux`. It's just reapplying https://github.com/denoland/deno/pull/22152.

```patch
diff --git a/tests/Cargo.toml b/tests/Cargo.toml
index d79b931..483ef3f 100644
--- a/tests/Cargo.toml
+++ b/tests/Cargo.toml
@@ -35,6 +35,7 @@ bytes.workspace = true
 chrono = { workspace = true, features = ["now"] }
 deno_bench_util.workspace = true
 deno_cache_dir.workspace = true
+deno_core = { workspace = true, features = ["unsafe_use_unprotected_platform"] }
 deno_lockfile.workspace = true
 deno_semver.workspace = true
 deno_terminal.workspace = true
```
