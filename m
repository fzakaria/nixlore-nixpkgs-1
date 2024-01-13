From: "arijoon" <arijoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_solana-cli_1.14.23=E2=86=92_1.16.27?=
Date: Sat, 13 Jan 2024 11:57:33 +0000
Message-ID: <280604.c1890430722@nixpkgs.nixlore.dev>
In-Reply-To: <280604@nixpkgs.nixlore.dev>
References: <280604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280604#issuecomment-1890430722
X-GitHub-Login: arijoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So until is fixed I can't do anything more, as soon as it is fixed I will post my pr

Thanks @aikooo7 , did you manage to build it for the current version? (`1.14.23`)
On the master of nixpkgs I couldn't even build the existing version of Solana due a rocksdb issue
```
"enum_(unnamed_at_rocksdb/include/rocksdb/c_h_981_1)" is not a valid Ident
```
I also found this commit on homebrew PRs. Seems like they patched this part in order to make the build work: https://github.com/Homebrew/homebrew-core/pull/156930/files
```patch
diff --git a/sdk/program/src/account_info.rs b/sdk/program/src/account_info.rs
index 372370d0e15a0f2877b02ad29586e5b352438b24..3db3e9839b6535786e60be5602c03d0c909bf937 100644
--- a/sdk/program/src/account_info.rs
+++ b/sdk/program/src/account_info.rs
@@ -182,6 +182,7 @@ impl<'a> AccountInfo<'a> {
         Ok(())
     }

+    #[rustversion::attr(since(1.72), allow(invalid_reference_casting))]
     pub fn assign(&self, new_owner: &Pubkey) {
         // Set the non-mut owner field
         unsafe {
```
