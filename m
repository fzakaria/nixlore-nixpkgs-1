From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.99.0 -> 3.122.0
Date: Sun, 14 Jul 2024 09:37:33 +0000
Message-ID: <325527.c2227282198@nixpkgs.nixlore.dev>
In-Reply-To: <325527@nixpkgs.nixlore.dev>
References: <325527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325527#issuecomment-2227282198
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for me it reproducibly fails in `checkPhase` for `pulumi` with a timeout:
```
pulumi> Running phase: checkPhase
pulumi> evaling implicit 'preCheck' string hook
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/authhelpers     0.314s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/backend 0.538s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/backend/display 0.906s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/backend/display/internal/terminal       0.214s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/backend/filestate       1.059s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/backend/httpstate       12.699s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/backend/httpstate/client        0.382s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/cmd/pulumi      1.728s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/codegen 0.359s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/codegen/cgstrings       0.207s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/codegen/convert 0.324s
pulumi> ?       github.com/pulumi/pulumi/pkg/v3/codegen/dotnet  [no test files]
pulumi> ?       github.com/pulumi/pulumi/pkg/v3/codegen/go      [no test files]
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/codegen/hcl2/model      0.391s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/codegen/hcl2/model/pretty       0.213s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/codegen/hcl2/syntax     0.379s
pulumi> ?       github.com/pulumi/pulumi/pkg/v3/codegen/nodejs  [no test files]
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/codegen/nodejs/tstypes  0.248s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/codegen/pcl     2.546s
pulumi> ?       github.com/pulumi/pulumi/pkg/v3/codegen/python  [no test files]
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/codegen/report  1.372s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/codegen/testing/test    0.610s
pulumi> ok      github.com/pulumi/pulumi/pkg/v3/engine  0.428s
``` 
and then it fails with:
```
pulumi> goroutine 29710 [select]:
pulumi> net.(*netFD).connect.func2()
pulumi>         /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/fd_unix.go:118 +0x70                                                                                                  pulumi> created by net.(*netFD).connect in goroutine 29599                                                                                                                                                   pulumi>         /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/fd_unix.go:117 +0x2b4
pulumi>
pulumi> goroutine 29844 [chan receive]:
pulumi> github.com/pulumi/pulumi/pkg/v3/engine.newDeployment.func1()                                                                                                                                         pulumi>         /private/tmp/nix-build-pulumi-3.122.0.drv-0/pulumi/pkg/engine/deployment.go:193 +0x40
pulumi> created by github.com/pulumi/pulumi/pkg/v3/engine.newDeployment in goroutine 8806
pulumi>         /private/tmp/nix-build-pulumi-3.122.0.drv-0/pulumi/pkg/engine/deployment.go:192 +0x2ac
pulumi> FAIL    github.com/pulumi/pulumi/pkg/v3/engine/lifecycletest    600.695s
pulumi> FAIL
```

I can build all other packages from `nixpkgs-review` with my oauth token from github, but not _within_  the derivation of `pulumi`.
Maybe we should just deactivate `checkPhase` if it constantly fails due to githubs rate limiting?
