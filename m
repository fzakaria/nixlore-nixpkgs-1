From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pulumi: 3.156.0 -> 3.162.0
Date: Fri, 11 Apr 2025 12:27:37 +0000
Message-ID: <393740.c2796775314@nixpkgs.nixlore.dev>
In-Reply-To: <393740@nixpkgs.nixlore.dev>
References: <393740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393740#issuecomment-2796775314
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a test failure for x86_64-darwin for `pulumi`:

```
--- FAIL: TestGetDocLinkForPulumiType (0.08s)
    --- FAIL: TestGetDocLinkForPulumiType/Generate_ResourceOptionsLink_Specified (0.02s)
        doc_test.go:84:
                Error Trace:    /private/tmp/nix-build-pulumi-3.162.0.drv-0/pulumi/pkg/codegen/go/doc_test.go:84
                Error:          Not equal:
                                expected: "https://pkg.go.dev/github.com/pulumi/pulumi/sdk/go/pulumi?tab=doc#ResourceOption"
                                actual  : "https://pkg.go.dev/github.com/pulumi/pulumi/sdk/v2/go/pulumi?tab=doc#ResourceOption"

                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -https://pkg.go.dev/github.com/pulumi/pulumi/sdk/go/pulumi?tab=doc#ResourceOption
                                +https://pkg.go.dev/github.com/pulumi/pulumi/sdk/v2/go/pulumi?tab=doc#ResourceOption
                Test:           TestGetDocLinkForPulumiType/Generate_ResourceOptionsLink_Specified
    --- FAIL: TestGetDocLinkForPulumiType/Generate_ResourceOptionsLink_Unspecified (0.02s)
        doc_test.go:101:
                Error Trace:    /private/tmp/nix-build-pulumi-3.162.0.drv-0/pulumi/pkg/codegen/go/doc_test.go:101
                Error:          Not equal:
                                expected: "https://pkg.go.dev/github.com/pulumi/pulumi/sdk/v3/go/pulumi?tab=doc#ResourceOption"
                                actual  : "https://pkg.go.dev/github.com/pulumi/pulumi/sdk/v2/go/pulumi?tab=doc#ResourceOption"

                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -https://pkg.go.dev/github.com/pulumi/pulumi/sdk/v3/go/pulumi?tab=doc#ResourceOption
                                +https://pkg.go.dev/github.com/pulumi/pulumi/sdk/v2/go/pulumi?tab=doc#ResourceOption
                Test:           TestGetDocLinkForPulumiType/Generate_ResourceOptionsLink_Unspecified
FAIL
FAIL    github.com/pulumi/pulumi/pkg/v3/codegen/go      3.228s
FAIL
```
