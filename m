From: "MaxSilvesterQWE" <MaxSilvesterQWE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox
Date: Fri, 03 May 2024 01:39:26 +0000
Message-ID: <300483.c2092006845@nixpkgs.nixlore.dev>
In-Reply-To: <300483@nixpkgs.nixlore.dev>
References: <300483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300483#issuecomment-2092006845
X-GitHub-Login: MaxSilvesterQWE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~`git bisect` tells me the first bad commit was f6bcc42acbadb0761037fdd9bd27c2f8b074eca1. I'm not sure if this is correct, because this commit is a qemu version bump (`qemu: 8.2.2 -> 8.2.3`). This build failure can also be seen in the pull request: https://github.com/NixOS/nixpkgs/pull/307250#issuecomment-2081104056.~

EDIT:
I've tried building it again on another machine and it worked. I think a file somehow got corrupted on the other machine, because the build contains strange errors like `/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(36): Error! E1055: Unable to open 'os2.h'` and
```
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(62): Error! E1022: Missing or misspelled data type near 'USHORT'
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(63): Error! E1022: Missing or misspelled data type near 'USHORT'
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(64): Error! E1022: Missing or misspelled data type near 'CHAR'
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(64): Error! E1011: Symbol 'USHORT' has not been declared
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(65): Error! E1098: Maximum struct or union size is 64K
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(71): Error! E1009: Expecting ',' but found 'psz'
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(71): Error! E1116: An id list not allowed except for function definition
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(72): Error! E1022: Missing or misspelled data type near 'PSZ'
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(72): Error! E1009: Expecting ',' but found 'psz'
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(72): Error! E1116: An id list not allowed except for function definition
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(78): Error! E1022: Missing or misspelled data type near 'HFILE'
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(79): Error! E1022: Missing or misspelled data type near 'HFILE'
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(80): Error! E1022: Missing or misspelled data type near 'BOOL'
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(80): Error! E1011: Symbol 'FALSE' has not been declared
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(80): Error! E1054: Expression must be constant
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(81): Error! E1022: Missing or misspelled data type near 'USHORT'
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(88): Error! E1009: Expecting ',' but found 'psz'
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(91): Error! E1011: Symbol 'psz' has not been declared
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(91): Error! E1045: Subscript on non-array
/build/VirtualBox-7.0.14/src/VBox/Main/src-helper-apps/os2/os2_util.c(112): Error! E1147: Too many errors: compilation aborted
```
Additionally, `enableWebService` was set to false.
