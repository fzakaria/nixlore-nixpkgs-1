From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pulumi: 3.122.0 -> 3.152.0
Date: Tue, 25 Feb 2025 22:09:58 +0000
Message-ID: <382594.c2683407935@nixpkgs.nixlore.dev>
In-Reply-To: <382594@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594#issuecomment-2683407935
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python module still has a lot of changes in the update commit, but overall review is now much easier, thank you!

Looks good, so far, but... I have a build failure for `pulumi`, and only on x86_64-darwin:

```
error: build of '/nix/store/22ix7xanxgq9rmvm8pz15b7shblgzbd6-pulumi-3.152.0.drv' on 'ssh://nix-darwin' failed: builder for '/nix/store/22ix7xanxgq9rmvm8pz15b7shblgzbd6-pulumi-3.152.0.drv' failed with exit code 1;
       last 25 log lines:
       > Building subPackage ./util/cmdutil
       > Building subPackage ./util/gsync
       > Building subPackage ./util/nosleep
       > Building subPackage ./util/rpcdebug
       > Building subPackage ./util/testutil
       > Building subPackage ./util/tracing
       > Building subPackage ./util/validation
       > Building subPackage ./workspace
       > buildPhase completed in 8 minutes 44 seconds
       > Running phase: checkPhase
       > ok     github.com/pulumi/pulumi/pkg/v3/authhelpers     2.935s
       > ok      github.com/pulumi/pulumi/pkg/v3/backend 4.863s
       > ok      github.com/pulumi/pulumi/pkg/v3/backend/display 9.604s
       > ok      github.com/pulumi/pulumi/pkg/v3/backend/display/internal/terminal       2.640s
       > ok      github.com/pulumi/pulumi/pkg/v3/backend/diy     8.693s
       > --- FAIL: TestTokenSourceWithClient (21.33s)
       >     token_source_test.go:175:
       >            Error Trace:    /private/tmp/nix-build-pulumi-3.152.0.drv-0/pulumi/pkg/backend/httpstate/token_source_test.go:175
       >              Error:          Not equal:
       >                             expected: 2
       >                            actual  : 4
       >            Test:           TestTokenSourceWithClient
       > FAIL
       > FAIL   github.com/pulumi/pulumi/pkg/v3/backend/httpstate       34.892s
       > FAIL
       For full logs, run 'nix log /nix/store/22ix7xanxgq9rmvm8pz15b7shblgzbd6-pulumi-3.152.0.drv'.
```

Interestingly... it failed differently when I ran it another time:

```
error: build of '/nix/store/22ix7xanxgq9rmvm8pz15b7shblgzbd6-pulumi-3.152.0.drv' on 'ssh://nix-darwin' failed: builder for '/nix/store/22ix7xanxgq9rmvm8pz15b7shblgzbd6-pulumi-3.152.0.drv' failed with exit code 1;
       last 25 log lines:
       > ok      github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batch1  2.296s [no tests to run]
       > ok    github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batch2  2.357s [no tests to run]
       > ok    github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batch3  2.473s [no tests to run]
       > ok    github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batch4  2.471s [no tests to run]
       > ok    github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batch5  3.790s [no tests to run]
       > ok    github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batch6  3.497s [no tests to run]
       > ok    github.com/pulumi/pulumi/pkg/v3/codegen/dotnet/gen_program_test/batchyaml       3.708s [no tests to run]
       > --- FAIL: TestGetDocLinkForPulumiType (0.06s)
       >     --- FAIL: TestGetDocLinkForPulumiType/Generate_ResourceOptionsLink_Specified (0.01s)
       >         doc_test.go:84:
       >                     Error Trace:    /private/tmp/nix-build-pulumi-3.152.0.drv-1/pulumi/pkg/codegen/go/doc_test.go:84
       >               Error:          Not equal:
       >                                     expected: "https://pkg.go.dev/github.com/pulumi/pulumi/sdk/go/pulumi?tab=doc#ResourceOption"
       >                                   actual  : "https://pkg.go.dev/github.com/pulumi/pulumi/sdk/v3/go/pulumi?tab=doc#ResourceOption"
       >
       >                               Diff:
       >                                  --- Expected
       >                                   +++ Actual
       >                                     @@ -1 +1 @@
       >                                    -https://pkg.go.dev/github.com/pulumi/pulumi/sdk/go/pulumi?tab=doc#ResourceOption
       >                              +https://pkg.go.dev/github.com/pulumi/pulumi/sdk/v3/go/pulumi?tab=doc#ResourceOption
       >                   Test:           TestGetDocLinkForPulumiType/Generate_ResourceOptionsLink_Specified
       > FAIL
       > FAIL  github.com/pulumi/pulumi/pkg/v3/codegen/go      2.469s
       > FAIL
       For full logs, run 'nix log /nix/store/22ix7xanxgq9rmvm8pz15b7shblgzbd6-pulumi-3.152.0.drv'.
```

But both only on x86_64-darwin.
