From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gitbutler_0.14.19_=E2=86=92_0.14.35?=
Date: Mon, 30 Jun 2025 13:37:35 +0000
Message-ID: <419314.c3019198396@nixpkgs.nixlore.dev>
In-Reply-To: <419314@nixpkgs.nixlore.dev>
References: <419314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419314#issuecomment-3019198396
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can apply the following patch to `Cargo.toml` to make `cargo vendor` work:

```patch
diff --git a/Cargo.toml b/Cargo.toml
index e013aa654b..98e27cfd07 100644
--- a/Cargo.toml
+++ b/Cargo.toml
@@ -5,9 +5,10 @@
 [workspace.dependencies]
 bstr = "1.11.1"
 # Add the `tracing` or `tracing-detail` features to see more of gitoxide in the logs. Useful to see which programs it invokes.
-gix = { git = "https://github.com/GitoxideLabs/gitoxide", branch = "main", version = "0.72.1", default-features = false, features = [
+gix = { git = "https://github.com/GitoxideLabs/gitoxide", branch = "main", default-features = false, features = [
 ] }
-gix-testtools = "0.16.1"
+gix-testtools = { git = "https://github.com/GitoxideLabs/gitoxide", branch = "main", default-features = false, features = [ ] }
+
 insta = "1.43.1"
 git2 = { version = "0.20.0", features = [
     "vendored-openssl",
@@ -83,6 +84,8 @@
 git2-hooks = { version = "0.5.0" }
 itertools = "0.14.0"
 
+[patch.crates-io]
+gix-path = { git = "https://github.com/GitoxideLabs/gitoxide", branch = "main" }
 
 [profile.release]
 codegen-units = 1 # Compile crates one after another so the compiler can optimize better
```
