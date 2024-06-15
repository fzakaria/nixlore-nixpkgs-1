From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: actually run go tests
Date: Sat, 15 Jun 2024 20:57:30 +0000
Message-ID: <320085.c2170757712@nixpkgs.nixlore.dev>
In-Reply-To: <320085@nixpkgs.nixlore.dev>
References: <320085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320085#issuecomment-2170757712
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this consistently fails to build for me:

```
2024/06/15 20:56:10 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/go-build3765734460/b001/data/actions_artifacts

[1] Test Check
OK

All done (checks: 1).
--- FAIL: TestAddRecursiveExclude (0.00s)
    --- FAIL: TestAddRecursiveExclude/File_inside_directory (0.00s)
        --- FAIL: TestAddRecursiveExclude/File_inside_directory/No_exclude (0.00s)
            dump_test.go:83:
                        Error Trace:    /build/source/cmd/dump_test.go:83
                        Error:          Not equal:
                                        expected: "deep/nested/folder/example"
                                        actual  : "deep/nested/folder/another-file"

                                        Diff:
                                        --- Expected
                                        +++ Actual
                                        @@ -1 +1 @@
                                        -deep/nested/folder/example
                                        +deep/nested/folder/another-file
                        Test:           TestAddRecursiveExclude/File_inside_directory/No_exclude
            dump_test.go:84:
                        Error Trace:    /build/source/cmd/dump_test.go:84
                        Error:          Not equal:
                                        expected: "deep/nested/folder/another-file"
                                        actual  : "deep/nested/folder/example"

                                        Diff:
                                        --- Expected
                                        +++ Actual
                                        @@ -1 +1 @@
                                        -deep/nested/folder/another-file
                                        +deep/nested/folder/example
                        Test:           TestAddRecursiveExclude/File_inside_directory/No_exclude

Forgejo: Protocol: format length error

Forgejo: Protocol: format length error

Forgejo: Protocol: write error

Forgejo: Protocol: write error

2024/06/15 20:56:11 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/TestMigratePackages255460776/001
2024/06/15 20:56:11 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/TestMigrateActionsArtifacts2597845411/001
2024/06/15 20:56:11 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/TestMigrateActionsArtifacts2597845411/002
2024/06/15 20:56:11 ...d/migrate_storage.go:174:func3() [W] ignored: actions artifact /notfound exists in the database but not in storage
FAIL
FAIL    code.gitea.io/gitea/cmd 1.012s
FAIL
error: builder for '/nix/store/l1cgsk6jmnjk7i8jr2d5ha1hpggdics4-forgejo-7.0.4.drv' failed with exit code 1;
       last 10 log lines:
       >
       > Forgejo: Protocol: write error
       >
       > 2024/06/15 20:56:11 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/TestMigratePackages255460776/001
       > 2024/06/15 20:56:11 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/TestMigrateActionsArtifacts2597845411/001
       > 2024/06/15 20:56:11 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/TestMigrateActionsArtifacts2597845411/002
       > 2024/06/15 20:56:11 ...d/migrate_storage.go:174:func3() [W] ignored: actions artifact /notfound exists in the database but not in storage
       > FAIL
       > FAIL    code.gitea.io/gitea/cmd 1.012s
       > FAIL
       For full logs, run 'nix log /nix/store/l1cgsk6jmnjk7i8jr2d5ha1hpggdics4-forgejo-7.0.4.drv'.
```
