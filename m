From: "Rhys" <rimmington@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetch-npm-deps: handle all git+ urls the same during fixup
Date: Sat, 13 Jan 2024 03:05:14 +0000
Message-ID: <280647.patch.8feda1aaac9d@nixpkgs.nixlore.dev>
In-Reply-To: <280647@nixpkgs.nixlore.dev>
References: <280647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280647/commits/8feda1aaac9dba0c739dcc42e1364fc62127e4f0
X-GitHub-Login: rimmington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/fetch-npm-deps/src/main.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
index dc20c7297049..01c74d56ac5e 100644
--- a/pkgs/build-support/node/fetch-npm-deps/src/main.rs
+++ b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
@@ -66,7 +66,7 @@ fn fixup_lockfile(
             {
                 if let Some(Value::String(resolved)) = package.get("resolved") {
                     if let Some(Value::String(integrity)) = package.get("integrity") {
-                        if resolved.starts_with("git+ssh://") {
+                        if resolved.starts_with("git+") {
                             fixed = true;
 
                             package
