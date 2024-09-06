From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `aws-sdk-cpp` on `x86_64-darwin`
Date: Fri, 06 Sep 2024 13:09:50 +0000
Message-ID: <340087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340087
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/trunk/aws-sdk-cpp.x86_64-darwin

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `aws-sdk-cpp` on `x86_64-darwin`

### Build log
```
/tmp/nix-build-aws-sdk-cpp-1.11.336.drv-2/source/tests/aws-cpp-sdk-identity-management-tests/auth/STSProfileCredentialsProviderTest.cpp:158: Failure
Expected equality of these values:
  ACCESS_KEY_ID_2
    Which is: "accessKeyId2"
  actualCredentials.GetAWSAccessKeyId().c_str()
    Which is: ""
[  FAILED  ] STSProfileCredentialsProviderTest.TestCredentialsLoadAndCache (0 ms)
/tmp/nix-build-aws-sdk-cpp-1.11.336.drv-2/source/tests/aws-cpp-sdk-identity-management-tests/auth/STSProfileCredentialsProviderTest.cpp:235: Failure
Expected equality of these values:
  1
  stsCallCounter
    Which is: 0
[  FAILED  ] STSProfileCredentialsProviderTest.AssumeRoleWithStaticAndSourceProfile (0 ms)
/tmp/nix-build-aws-sdk-cpp-1.11.336.drv-2/source/tests/aws-cpp-sdk-identity-management-tests/auth/STSProfileCredentialsProviderTest.cpp:285: Failure
Expected equality of these values:
  ACCESS_KEY_ID_2
    Which is: "accessKeyId2"
  actualCredentials.GetAWSAccessKeyId().c_str()
    Which is: ""
[  FAILED  ] STSProfileCredentialsProviderTest.AssumeRoleWithProcessCredentials (0 ms)
/tmp/nix-build-aws-sdk-cpp-1.11.336.drv-2/source/tests/aws-cpp-sdk-identity-management-tests/auth/STSProfileCredentialsProviderTest.cpp:478: Failure
Value of: actualCredentials.IsExpiredOrEmpty()
  Actual: true
Expected: false
[  FAILED  ] STSProfileCredentialsProviderTest.AssumeRoleRecursively (0 ms)
/tmp/nix-build-aws-sdk-cpp-1.11.336.drv-2/source/tests/aws-cpp-sdk-identity-management-tests/auth/STSProfileCredentialsProviderTest.cpp:526: Failure
Value of: actualCredentials.IsExpiredOrEmpty()
  Actual: true
Expected: false
[  FAILED  ] STSProfileCredentialsProviderTest.AssumeRoleSelfReferencing (0 ms)
/tmp/nix-build-aws-sdk-cpp-1.11.336.drv-2/source/tests/aws-cpp-sdk-identity-management-tests/auth/STSProfileCredentialsProviderTest.cpp:581: Failure
Value of: actualCredentials.IsExpiredOrEmpty()
  Actual: true
Expected: false
[  FAILED  ] STSProfileCredentialsProviderTest.AssumeRoleSelfReferencingSourceProfile (0 ms)
[==========] 22 tests from 4 test suites ran. (6097 ms total)
[  PASSED  ] 16 tests.
make[2]: *** [tests/aws-cpp-sdk-identity-management-tests/CMakeFiles/aws-cpp-sdk-identity-management-tests.dir/build.make:185: tests/aws-cpp-sdk-identity-management-tests/aws-cpp-sdk-identity-management-tests] Error 1
make[2]: *** Deleting file 'tests/aws-cpp-sdk-identity-management-tests/aws-cpp-sdk-identity-management-tests'
make[1]: *** [CMakeFiles/Makefile2:869: tests/aws-cpp-sdk-identity-management-tests/CMakeFiles/aws-cpp-sdk-identity-management-tests.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
### Notify maintainers

cc @orivej

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.11 (Vicuna), 24.11.20240831.12228ff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/bd4fmzws6n5542khxbifbkr6nrygi232-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340087
