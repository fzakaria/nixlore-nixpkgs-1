From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetch-npm-deps: be less noisy
Date: Fri, 09 Aug 2024 13:39:06 +0000
Message-ID: <333454.patch.d7ceccba105c@nixpkgs.nixlore.dev>
In-Reply-To: <333454@nixpkgs.nixlore.dev>
References: <333454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333454/commits/d7ceccba105c9acc754c3a6ab0e61424589d670f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before every package in node_modules was printed. Lets be a bit more
quiet and drop that.
---
 pkgs/build-support/node/fetch-npm-deps/src/main.rs | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
index cb06d32600e8..3339c2fd2ce5 100644
--- a/pkgs/build-support/node/fetch-npm-deps/src/main.rs
+++ b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
@@ -244,8 +244,6 @@ fn main() -> anyhow::Result<()> {
     cache.init()?;
 
     packages.into_par_iter().try_for_each(|package| {
-        eprintln!("{}", package.name);
-
         let tarball = package
             .tarball()
             .map_err(|e| anyhow!("couldn't fetch {} at {}: {e:?}", package.name, package.url))?;
