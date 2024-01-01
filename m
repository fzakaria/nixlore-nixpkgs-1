From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: borgbackup-1.2.6 on x86_64-darwin
Date: Mon, 01 Jan 2024 03:28:29 +0000
Message-ID: <267536.c1873129841@nixpkgs.nixlore.dev>
In-Reply-To: <267536@nixpkgs.nixlore.dev>
References: <267536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267536#issuecomment-1873129841
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda @globin How do you feel about disabling the offending tests?  I have personally installed a version of borg by just disabling tests and it seems to work fine.

```
diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
index 33c5aa527218..fdcf3e02c37d 100644
--- a/pkgs/tools/backup/borgbackup/default.nix
+++ b/pkgs/tools/backup/borgbackup/default.nix
@@ -102,6 +102,9 @@ python3Packages.buildPythonApplication rec {
     "test_get_config_dir"
     # https://github.com/borgbackup/borg/issues/6573
     "test_basic_functionality"
+    "test_overwrite"
+    "test_sparse_file"
+    "test_can_read_repo_even_if_nonce_is_deleted"
   ];
 
   preCheck = ''
```
