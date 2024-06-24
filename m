From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rubyfmt: ignore warnings in ruby build as well
Date: Mon, 24 Jun 2024 19:08:39 +0000
Message-ID: <322233.patch.dbfefa098dad@nixpkgs.nixlore.dev>
In-Reply-To: <322233@nixpkgs.nixlore.dev>
References: <322233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322233/commits/dbfefa098dad5c4c6119810d7f23552cdb046b39
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rubyfmt/0003-ignore-warnings.patch      | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rubyfmt/0003-ignore-warnings.patch b/pkgs/development/tools/rubyfmt/0003-ignore-warnings.patch
index 1f5b24020af9..6c46ebb06087 100644
--- a/pkgs/development/tools/rubyfmt/0003-ignore-warnings.patch
+++ b/pkgs/development/tools/rubyfmt/0003-ignore-warnings.patch
@@ -1,3 +1,15 @@
+diff --git i/librubyfmt/build.rs w/librubyfmt/build.rs
+index 296b749..941a4ca 100644
+--- i/librubyfmt/build.rs
++++ w/librubyfmt/build.rs
+@@ -166,6 +166,7 @@ fn run_configure(ruby_checkout_path: &Path) -> Output {
+         command
+             .arg("--target=aarch64-unknown-linux-gnu")
+             .arg("--host=x86_64")
++            .arg("--disable-werror")
+             .env("CC", "aarch64-linux-gnu-gcc")
+             .env("AR", "aarch64-linux-gnu-ar")
+             .env("RANLIB", "aarch64-linux-gnu-ranlib");
 diff --git i/librubyfmt/src/lib.rs w/librubyfmt/src/lib.rs
 index 9b94b5f..b78e99f 100644
 --- i/librubyfmt/src/lib.rs
@@ -5,4 +17,5 @@ index 9b94b5f..b78e99f 100644
 @@ -1,4 +1,3 @@
 -#![deny(warnings, missing_copy_implementations)]
  #![allow(clippy::upper_case_acronyms, clippy::enum_variant_names)]
- 
\ No newline at end of file
+ 
+ use serde::de::value;
\ No newline at end of file
