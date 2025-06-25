From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependency-track: use protogen_30 to fix build
Date: Wed, 25 Jun 2025 08:16:44 +0000
Message-ID: <419507.r2957125880@nixpkgs.nixlore.dev>
In-Reply-To: <419507@nixpkgs.nixlore.dev>
References: <419507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419507#pullrequestreview-2957125880
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm that this fixes this build failure:

```
       > [ERROR]   symbol:   class Generated
       > [ERROR]   location: package com.google.protobuf
       > [ERROR] /build/source/target/generated-sources/trivy/proto/scanner/v1/ScanOptionsOrBuilder.java:[8,21] cannot find symbol
       > [ERROR]   symbol:   class Generated
       > [ERROR]   location: package com.google.protobuf
       > [ERROR] /build/source/target/generated-sources/trivy/proto/scanner/v1/ScanOptions.java:[11,21] cannot find symbol
       > [ERROR]   symbol:   class Generated
       > [ERROR]   location: package com.google.protobuf
       > [ERROR] /build/source/target/generated-sources/trivy/proto/scanner/v1/ScanRequestOrBuilder.java:[8,21] cannot find symbol
       > [ERROR]   symbol:   class Generated
       > [ERROR]   location: package com.google.protobuf
       > [ERROR] /build/source/target/generated-sources/trivy/proto/scanner/v1/ScanRequest.java:[11,21] cannot find symbol
       > [ERROR]   symbol:   class Generated
       > [ERROR]   location: package com.google.protobuf
       > [ERROR] /build/source/target/generated-sources/trivy/proto/scanner/v1/Service.java:[8,21] cannot find symbol
       > [ERROR]   symbol:   class Generated
       > [ERROR]   location: package com.google.protobuf
       > [ERROR] -> [Help 1]
       > [ERROR]
       > [ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
       > [ERROR] Re-run Maven using the -X switch to enable full debug logging.
       > [ERROR]
       > [ERROR] For more information about the errors and possible solutions, please read the following articles:
       > [ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/MojoFailureException
       > 
       For full logs, run:
         nix log /nix/store/1a1kr5wd4v9g7n5dxqq9zz3j1yvc669i-dependency-track-4.13.2.drv
error: builder for '/nix/store/1a1kr5wd4v9g7n5dxqq9zz3j1yvc669i-dependency-track-4.13.2.drv' failed with exit code 1

```

Backporting is also fine, because the `protobuf` and `protobuf_30` are the same in 25.05.

Reviewed-by: blitz <blitz@users.noreply.github.com>
