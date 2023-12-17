From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] bcachefs in NixOS
Date: Sun, 17 Dec 2023 16:00:07 +0000
Message-ID: <269580.c1859209791@nixpkgs.nixlore.dev>
In-Reply-To: <269580@nixpkgs.nixlore.dev>
References: <269580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269580#issuecomment-1859209791
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git i/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix w/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
index c58c4e67e4d0..ba122ff92651 100644
--- i/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
+++ w/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
@@ -6,8 +6,8 @@
 # bcachefs-tools stores the expected-revision in:
 #   https://evilpiepirate.org/git/bcachefs-tools.git/tree/.bcachefs_revision
 # but this does not means that it'll be the latest-compatible revision
-, currentCommit ? "4d2faeb4fb58c389dc9f76b8d5ae991ef4497e04"
-, diffHash ? "sha256-DtMc8P4lTRzvS6PVvD7WtWEPsfnxIXSpqMsKKWs+edI="
+, currentCommit ? "08398d3534d8cdba7d90d2e37ac8bdb3e143dedf"
+, diffHash ? "sha256-diokoy0m6DeEAVe0lRkgSLkhx9xoDpVMyLJnPwLux+Q="
 , kernelPatches # must always be defined in bcachefs' all-packages.nix entry because it's also a top-level attribute supplied by callPackage
 , argsOverride ? {}
 , ...
@@ -41,6 +41,10 @@
         name = "bcachefs-${currentCommit}.diff";
         url = "https://evilpiepirate.org/git/bcachefs.git/rawdiff/?id=${currentCommit}&id2=v${lib.versions.majorMinor kernel.version}";
         sha256 = diffHash;
+        excludes = [
+          "include/linux/generic-radix-tree.h"
+          "lib/generic-radix-tree.c"
+        ];
       };
     } ] ++ kernelPatches;
 }))
```

Here we go.
