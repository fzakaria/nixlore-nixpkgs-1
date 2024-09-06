From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `aws-sdk-cpp` on `x86_64-darwin`
Date: Fri, 06 Sep 2024 21:23:43 +0000
Message-ID: <340087.c2334830046@nixpkgs.nixlore.dev>
In-Reply-To: <340087@nixpkgs.nixlore.dev>
References: <340087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340087#issuecomment-2334830046
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW these are the failing tests:

```
aws-sdk-cpp-x86_64-darwin> /tmp/nix-build-aws-sdk-cpp-1.11.336.drv-4/source/tests/aws-cpp-sdk-identity-management-tests/auth/STSProfileCredentialsProviderTest.cpp:158: Failure
aws-sdk-cpp-x86_64-darwin> Expected equality of these values:
aws-sdk-cpp-x86_64-darwin>   ACCESS_KEY_ID_2
aws-sdk-cpp-x86_64-darwin>     Which is: "accessKeyId2"
aws-sdk-cpp-x86_64-darwin>   actualCredentials.GetAWSAccessKeyId().c_str()
aws-sdk-cpp-x86_64-darwin>     Which is: ""
aws-sdk-cpp-x86_64-darwin> [  FAILED  ] STSProfileCredentialsProviderTest.TestCredentialsLoadAndCache (0 ms)
aws-sdk-cpp-x86_64-darwin> /tmp/nix-build-aws-sdk-cpp-1.11.336.drv-4/source/tests/aws-cpp-sdk-identity-management-tests/auth/STSProfileCredentialsProviderTest.cpp:235: Failure
aws-sdk-cpp-x86_64-darwin> Expected equality of these values:
aws-sdk-cpp-x86_64-darwin>   1
aws-sdk-cpp-x86_64-darwin>   stsCallCounter
aws-sdk-cpp-x86_64-darwin>     Which is: 0
aws-sdk-cpp-x86_64-darwin> [  FAILED  ] STSProfileCredentialsProviderTest.AssumeRoleWithStaticAndSourceProfile (0 ms)
aws-sdk-cpp-x86_64-darwin> /tmp/nix-build-aws-sdk-cpp-1.11.336.drv-4/source/tests/aws-cpp-sdk-identity-management-tests/auth/STSProfileCredentialsProviderTest.cpp:285: Failure
aws-sdk-cpp-x86_64-darwin> Expected equality of these values:
aws-sdk-cpp-x86_64-darwin>   ACCESS_KEY_ID_2
aws-sdk-cpp-x86_64-darwin>     Which is: "accessKeyId2"
aws-sdk-cpp-x86_64-darwin>   actualCredentials.GetAWSAccessKeyId().c_str()
aws-sdk-cpp-x86_64-darwin>     Which is: ""
aws-sdk-cpp-x86_64-darwin> [  FAILED  ] STSProfileCredentialsProviderTest.AssumeRoleWithProcessCredentials (0 ms)
aws-sdk-cpp-x86_64-darwin> /tmp/nix-build-aws-sdk-cpp-1.11.336.drv-4/source/tests/aws-cpp-sdk-identity-management-tests/auth/STSProfileCredentialsProviderTest.cpp:478: Failure
aws-sdk-cpp-x86_64-darwin> Value of: actualCredentials.IsExpiredOrEmpty()
aws-sdk-cpp-x86_64-darwin>   Actual: true
aws-sdk-cpp-x86_64-darwin> Expected: false
aws-sdk-cpp-x86_64-darwin> [  FAILED  ] STSProfileCredentialsProviderTest.AssumeRoleRecursively (0 ms)
aws-sdk-cpp-x86_64-darwin> /tmp/nix-build-aws-sdk-cpp-1.11.336.drv-4/source/tests/aws-cpp-sdk-identity-management-tests/auth/STSProfileCredentialsProviderTest.cpp:526: Failure
aws-sdk-cpp-x86_64-darwin> Value of: actualCredentials.IsExpiredOrEmpty()
aws-sdk-cpp-x86_64-darwin>   Actual: true
aws-sdk-cpp-x86_64-darwin> Expected: false
aws-sdk-cpp-x86_64-darwin> [  FAILED  ] STSProfileCredentialsProviderTest.AssumeRoleSelfReferencing (0 ms)
aws-sdk-cpp-x86_64-darwin> /tmp/nix-build-aws-sdk-cpp-1.11.336.drv-4/source/tests/aws-cpp-sdk-identity-management-tests/auth/STSProfileCredentialsProviderTest.cpp:581: Failure
aws-sdk-cpp-x86_64-darwin> Value of: actualCredentials.IsExpiredOrEmpty()
aws-sdk-cpp-x86_64-darwin>   Actual: true
aws-sdk-cpp-x86_64-darwin> Expected: false
aws-sdk-cpp-x86_64-darwin> [  FAILED  ] STSProfileCredentialsProviderTest.AssumeRoleSelfReferencingSourceProfile (0 ms)
aws-sdk-cpp-x86_64-darwin> [==========] 22 tests from 4 test suites ran. (6084 ms total)
aws-sdk-cpp-x86_64-darwin> [  PASSED  ] 16 tests.
```

I’m inclined to simply disable them on `x86_64-darwin` because I don’t think I feel like figuring out why on Earth this would happen.
