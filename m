From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 06 Apr 2025 22:29:57 +0000
Message-ID: <395906.rc2030289521@nixpkgs.nixlore.dev>
In-Reply-To: <395906.rc2030283632@nixpkgs.nixlore.dev>
References: <395906@nixpkgs.nixlore.dev> <395906.rc2030283632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395906#discussion_r2030289521
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
> @@ -57,24 +49,45 @@ buildGoModule rec {
> [...]
> +      "-X ${ldflagsPackageVariablePrefix}.VERSION=${version}"
> +      "-X ${ldflagsPackageVariablePrefix}.REVISION=${src.tag}"
> +    ];
>  
>    preCheck = ''
>      # Make the tests pass outside of GitLab CI
>      export CI=0
>    '';

Yup, that _almost_ lets all the unit tests pass.

`nix-build -A gitlab-runner`
```shell
this derivation will be built:
  /nix/store/fn2k474h7czjvndyzxj0c3cxbfn0dv59-gitlab-runner-17.2.0.drv
building '/nix/store/fn2k474h7czjvndyzxj0c3cxbfn0dv59-gitlab-runner-17.2.0.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/izl8h2jykg3fqndg0crs56xm9qgf9nwr-source
source root is source
Running phase: patchPhase
applying patch /nix/store/mqqh7daxi18gd1xmhd2p89zbf8l473mp-fix-shell-path.patch
patching file shells/bash.go
Hunk #1 succeeded at 4 with fuzz 2 (offset 1 line).
Hunk #2 succeeded at 377 (offset 69 lines).
applying patch /nix/store/5i5rm5zdnay1xlnqbqfsfnwvfk2b8cf4-remove-bash-test.patch
patching file shells/bash_test.go
Hunk #2 succeeded at 74 (offset -14 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
Building subPackage ./apps/gitlab-runner-helper
Building subPackage ./cache
Building subPackage ./cache/azure
Building subPackage ./cache/gcs
Building subPackage ./cache/gcsv2
Building subPackage ./cache/s3
Building subPackage ./cache/test
Building subPackage ./commands
Building subPackage ./commands/fleeting
Building subPackage ./commands/helpers
Building subPackage ./commands/helpers/archive
Building subPackage ./commands/helpers/archive/fastzip
Building subPackage ./commands/helpers/archive/gziplegacy
Building subPackage ./commands/helpers/archive/raw
Building subPackage ./commands/helpers/archive/tarzstd
Building subPackage ./commands/helpers/archive/ziplegacy
Building subPackage ./commands/helpers/meter
Building subPackage ./common
Building subPackage ./common/buildlogger
Building subPackage ./common/buildlogger/internal
Building subPackage ./common/buildlogger/internal/masker
Building subPackage ./common/buildlogger/internal/timestamper
Building subPackage ./common/buildlogger/internal/tokensanitizer
Building subPackage ./common/buildlogger/internal/urlsanitizer
Building subPackage ./common/buildtest
Building subPackage ./common/config/runner
Building subPackage ./common/config/runner/monitoring
Building subPackage ./executors
Building subPackage ./executors/custom
Building subPackage ./executors/custom/api
Building subPackage ./executors/custom/command
Building subPackage ./executors/docker
Building subPackage ./executors/docker/autoscaler
Building subPackage ./executors/docker/internal/exec
Building subPackage ./executors/docker/internal/labels
Building subPackage ./executors/docker/internal/networks
Building subPackage ./executors/docker/internal/pull
Building subPackage ./executors/docker/internal/user
Building subPackage ./executors/docker/internal/volumes
Building subPackage ./executors/docker/internal/volumes/parser
Building subPackage ./executors/docker/internal/volumes/permission
Building subPackage ./executors/docker/internal/wait
Building subPackage ./executors/docker/machine
Building subPackage ./executors/instance
Building subPackage ./executors/internal/autoscaler
Building subPackage ./executors/internal/autoscaler/logger
Building subPackage ./executors/kubernetes
Building subPackage ./executors/kubernetes/internal/pull
Building subPackage ./executors/parallels
Building subPackage ./executors/shell
Building subPackage ./executors/ssh
Building subPackage ./executors/virtualbox
Building subPackage ./executors/vm
Building subPackage ./helpers
Building subPackage ./helpers/archives
Building subPackage ./helpers/azure_key_vault/service
Building subPackage ./helpers/certificate
Building subPackage ./helpers/cli
Building subPackage ./helpers/container/helperimage
Building subPackage ./helpers/container/services
Building subPackage ./helpers/container/services/test
Building subPackage ./helpers/container/windows
Building subPackage ./helpers/dns
Building subPackage ./helpers/dns/test
Building subPackage ./helpers/docker
Building subPackage ./helpers/docker/auth
Building subPackage ./helpers/docker/errors
Building subPackage ./helpers/docker/test
Building subPackage ./helpers/featureflags
Building subPackage ./helpers/gcp_secret_manager/service
Building subPackage ./helpers/limitwriter
Building subPackage ./helpers/parallels
Building subPackage ./helpers/path
Building subPackage ./helpers/process
Building subPackage ./helpers/prometheus
Building subPackage ./helpers/retry
Building subPackage ./helpers/secrets
Building subPackage ./helpers/secrets/resolvers/azure_key_vault
Building subPackage ./helpers/secrets/resolvers/gcp_secret_manager
Building subPackage ./helpers/secrets/resolvers/vault
Building subPackage ./helpers/sentry
Building subPackage ./helpers/service
Building subPackage ./helpers/ssh
Building subPackage ./helpers/test
Building subPackage ./helpers/timeperiod
Building subPackage ./helpers/tls
Building subPackage ./helpers/tls/ca_chain
Building subPackage ./helpers/trace
Building subPackage ./helpers/url
Building subPackage ./helpers/vault
Building subPackage ./helpers/vault/auth_methods
Building subPackage ./helpers/vault/auth_methods/jwt
Building subPackage ./helpers/vault/internal/registry
Building subPackage ./helpers/vault/secret_engines
Building subPackage ./helpers/vault/secret_engines/generic
Building subPackage ./helpers/vault/secret_engines/kv_v2
Building subPackage ./helpers/vault/service
Building subPackage ./helpers/virtualbox
Building subPackage ./log
Building subPackage ./log/test
Building subPackage ./magefiles
package gitlab.com/gitlab-org/gitlab-runner/magefiles: build constraints exclude all Go files in /private/tmp/nix-build-gitlab-runner-17.2.0.drv-0/source/magefiles
Building subPackage ./magefiles/build
Building subPackage ./magefiles/ci
Building subPackage ./magefiles/docker
Building subPackage ./magefiles/env
Building subPackage ./magefiles/images
Building subPackage ./magefiles/kubernetes
Building subPackage ./magefiles/mageutils
Building subPackage ./magefiles/packagecloud
Building subPackage ./magefiles/packages
Building subPackage ./network
Building subPackage ./referees
Building subPackage ./scripts/check-test-directives
Building subPackage ./scripts/pull-images-for-tests
Building subPackage ./scripts/update-feature-flags-docs
Building subPackage ./session
Building subPackage ./session/proxy
Building subPackage ./session/terminal
Building subPackage ./shells
Building subPackage ./shells/shellstest
buildPhase completed in 1 minutes 5 seconds
Running phase: checkPhase
ok      gitlab.com/gitlab-org/gitlab-runner     0.654s
ok      gitlab.com/gitlab-org/gitlab-runner/cache       0.333s
ok      gitlab.com/gitlab-org/gitlab-runner/cache/azure 0.333s
ok      gitlab.com/gitlab-org/gitlab-runner/cache/gcs   0.408s
ok      gitlab.com/gitlab-org/gitlab-runner/cache/gcsv2 0.427s
ok      gitlab.com/gitlab-org/gitlab-runner/cache/s3    0.391s
ok      gitlab.com/gitlab-org/gitlab-runner/commands    11.807s
?       gitlab.com/gitlab-org/gitlab-runner/commands/fleeting   [no test files]
ok      gitlab.com/gitlab-org/gitlab-runner/commands/helpers    37.881s
ok      gitlab.com/gitlab-org/gitlab-runner/commands/helpers/archive    0.220s
ok      gitlab.com/gitlab-org/gitlab-runner/commands/helpers/archive/fastzip    0.235s
ok      gitlab.com/gitlab-org/gitlab-runner/commands/helpers/meter      0.214s
ok      gitlab.com/gitlab-org/gitlab-runner/common      0.391s
ok      gitlab.com/gitlab-org/gitlab-runner/common/buildlogger  0.223s
ok      gitlab.com/gitlab-org/gitlab-runner/common/buildlogger/internal/masker  0.214s
ok      gitlab.com/gitlab-org/gitlab-runner/common/buildlogger/internal/timestamper     0.239s
ok      gitlab.com/gitlab-org/gitlab-runner/common/buildlogger/internal/tokensanitizer  0.220s
ok      gitlab.com/gitlab-org/gitlab-runner/common/buildlogger/internal/urlsanitizer    0.218s
?       gitlab.com/gitlab-org/gitlab-runner/common/buildtest    [no test files]
ok      gitlab.com/gitlab-org/gitlab-runner/common/config/runner/monitoring     0.226s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/custom    0.374s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/custom/command    1.884s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker    0.385s
?       gitlab.com/gitlab-org/gitlab-runner/executors/docker/autoscaler [no test files]
ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker/internal/exec      0.388s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker/internal/labels    0.366s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker/internal/networks  0.371s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker/internal/pull      0.375s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker/internal/user      0.368s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker/internal/volumes   0.380s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker/internal/volumes/parser    0.225s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker/internal/volumes/permission        0.369s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker/internal/wait      5.379s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker/machine    9.287s
?       gitlab.com/gitlab-org/gitlab-runner/executors/instance  [no test files]
ok      gitlab.com/gitlab-org/gitlab-runner/executors/internal/autoscaler       0.431s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/internal/autoscaler/logger        0.224s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/kubernetes        107.879s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/kubernetes/internal/pull  0.246s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/parallels 0.377s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/shell     0.698s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/ssh       0.391s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/virtualbox        0.385s
ok      gitlab.com/gitlab-org/gitlab-runner/executors/vm        0.374s
ok      gitlab.com/gitlab-org/gitlab-runner/helpers     0.228s
ok      gitlab.com/gitlab-org/gitlab-runner/helpers/archives    0.277s
2025/04/06 22:28:28 http: TLS handshake error from 127.0.0.1:55440: remote error: tls: bad certificate
--- FAIL: TestCertificate (0.17s)
    x509_test.go:66: 
                Error Trace:    /private/tmp/nix-build-gitlab-runner-17.2.0.drv-0/source/helpers/certificate/x509_test.go:66
                Error:          Expect "Post "https://127.0.0.1:55438": tls: failed to verify certificate: x509: OSStatus -26276" to match "certificate signed by unknown authority|certificate is not trusted"
                Test:           TestCertificate
FAIL
FAIL    gitlab.com/gitlab-org/gitlab-runner/helpers/certificate 0.403s
FAIL
error: builder for '/nix/store/fn2k474h7czjvndyzxj0c3cxbfn0dv59-gitlab-runner-17.2.0.drv' failed with exit code 1;
       last 25 log lines:
       > ok        gitlab.com/gitlab-org/gitlab-runner/executors/docker/internal/volumes/parser    0.225s
       > ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker/internal/volumes/permission        0.369s
       > ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker/internal/wait      5.379s
       > ok      gitlab.com/gitlab-org/gitlab-runner/executors/docker/machine    9.287s
       > ?       gitlab.com/gitlab-org/gitlab-runner/executors/instance  [no test files]
       > ok     gitlab.com/gitlab-org/gitlab-runner/executors/internal/autoscaler       0.431s
       > ok      gitlab.com/gitlab-org/gitlab-runner/executors/internal/autoscaler/logger        0.224s
       > ok      gitlab.com/gitlab-org/gitlab-runner/executors/kubernetes        107.879s
       > ok    gitlab.com/gitlab-org/gitlab-runner/executors/kubernetes/internal/pull  0.246s
       > ok      gitlab.com/gitlab-org/gitlab-runner/executors/parallels 0.377s
       > ok      gitlab.com/gitlab-org/gitlab-runner/executors/shell     0.698s
       > ok      gitlab.com/gitlab-org/gitlab-runner/executors/ssh       0.391s
       > ok      gitlab.com/gitlab-org/gitlab-runner/executors/virtualbox        0.385s
       > ok      gitlab.com/gitlab-org/gitlab-runner/executors/vm        0.374s
       > ok      gitlab.com/gitlab-org/gitlab-runner/helpers     0.228s
       > ok      gitlab.com/gitlab-org/gitlab-runner/helpers/archives    0.277s
       > 2025/04/06 22:28:28 http: TLS handshake error from 127.0.0.1:55440: remote error: tls: bad certificate
       > --- FAIL: TestCertificate (0.17s)
       >     x509_test.go:66:
       >                Error Trace:    /private/tmp/nix-build-gitlab-runner-17.2.0.drv-0/source/helpers/certificate/x509_test.go:66
       >           Error:          Expect "Post "https://127.0.0.1:55438": tls: failed to verify certificate: x509: OSStatus -26276" to match "certificate signed by unknown authority|certificate is not trusted"
       >                Test:           TestCertificate
       > FAIL
       > FAIL     gitlab.com/gitlab-org/gitlab-runner/helpers/certificate 0.403s
       > FAIL
       For full logs, run 'nix log /nix/store/fn2k474h7czjvndyzxj0c3cxbfn0dv59-gitlab-runner-17.2.0.drv'.
```
Lets see if adding `cacert` to `nativeCheckInputs` helps.
