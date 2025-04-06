From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: Add main program, version check hook, and Nix update script. Fix Darwin builds.
Date: Sun, 06 Apr 2025 21:50:03 +0000
Message-ID: <395906.c2781689250@nixpkgs.nixlore.dev>
In-Reply-To: <395906@nixpkgs.nixlore.dev>
References: <395906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395906#issuecomment-2781689250
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some unit tests are attempting to bind to a port which is not allowed in the build sandbox on macOS (I have sandboxing turned on).

`nix-build -A gitlab-runner`
```
this derivation will be built:
  /nix/store/8gdxv2ircgfim23sl0ix465jwkr8mm36-gitlab-runner-17.2.0.drv
these 4 paths will be fetched (8.60 MiB download, 79.90 MiB unpacked):
  /nix/store/fqk7sya4w9n58q0xar7qc9d34i2smfzm-bash-interactive-5.2p37-dev
  /nix/store/npfch9pm9v39y3syy9rf0igahfmspj83-gitlab-runner-17.2.0-go-modules
  /nix/store/izl8h2jykg3fqndg0crs56xm9qgf9nwr-source
  /nix/store/58cj3q6r4k3ivqddg91lhzlvvcb349x3-version-check-hook
copying path '/nix/store/npfch9pm9v39y3syy9rf0igahfmspj83-gitlab-runner-17.2.0-go-modules' from 'https://cache.nixos.org'...
copying path '/nix/store/izl8h2jykg3fqndg0crs56xm9qgf9nwr-source' from 'https://cache.nixos.org'...
copying path '/nix/store/58cj3q6r4k3ivqddg91lhzlvvcb349x3-version-check-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/fqk7sya4w9n58q0xar7qc9d34i2smfzm-bash-interactive-5.2p37-dev' from 'https://cache.nixos.org'...
building '/nix/store/8gdxv2ircgfim23sl0ix465jwkr8mm36-gitlab-runner-17.2.0.drv'...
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
buildPhase completed in 1 minutes 8 seconds
Running phase: checkPhase
ok      gitlab.com/gitlab-org/gitlab-runner     0.666s
ok      gitlab.com/gitlab-org/gitlab-runner/cache       0.336s
ok      gitlab.com/gitlab-org/gitlab-runner/cache/azure 0.337s
ok      gitlab.com/gitlab-org/gitlab-runner/cache/gcs   0.393s
ok      gitlab.com/gitlab-org/gitlab-runner/cache/gcsv2 0.388s
ok      gitlab.com/gitlab-org/gitlab-runner/cache/s3    0.348s
time="2025-04-06T21:46:29Z" level=info msg="Created missing unique system ID" system_id=r_6opzTb0pOf5n
time="2025-04-06T21:46:29Z" level=info msg="Created missing unique system ID" system_id=r_d2tlDPwHTcEr
time="2025-04-06T21:46:29Z" level=info msg="Created missing unique system ID" system_id=r_9WqrYUE73LrL
time="2025-04-06T21:46:29Z" level=info msg="Created missing unique system ID" system_id=r_HPCw4TS6H8DR
time="2025-04-06T21:46:29Z" level=info msg="Created missing unique system ID" system_id=r_RiYIhWUkFOFL
time="2025-04-06T21:46:29Z" level=info msg="Created missing unique system ID" system_id=r_Rwct3f0UMf94
--- FAIL: TestRestrictHTTPMethods (0.00s)
    --- FAIL: TestRestrictHTTPMethods/HEAD (0.00s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 52 [running]:
testing.tRunner.func1.2({0x1024c1c80, 0x14000980720})
        /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/testing/testing.go:1734 +0x1ac
testing.tRunner.func1()
        /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/testing/testing.go:1737 +0x334
panic({0x1024c1c80?, 0x14000980720?})
        /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
        /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
        /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1028aaaa0, 0x140000b5500})
        /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/net/http/httptest/server.go:106 +0x28
gitlab.com/gitlab-org/gitlab-runner/commands.TestRestrictHTTPMethods.func1(0x14000623dc0)
        /private/tmp/nix-build-gitlab-runner-17.2.0.drv-0/source/commands/builds_helper_test.go:228 +0x150
testing.tRunner(0x14000623dc0, 0x140000b54c0)
        /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 51
        /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/testing/testing.go:1851 +0x374
FAIL    gitlab.com/gitlab-org/gitlab-runner/commands    0.536s
FAIL
error: builder for '/nix/store/8gdxv2ircgfim23sl0ix465jwkr8mm36-gitlab-runner-17.2.0.drv' failed with exit code 1;
       last 25 log lines:
       >     --- FAIL: TestRestrictHTTPMethods/HEAD (0.00s)
       > panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
       >  panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
       >
       > goroutine 52 [running]:
       > testing.tRunner.func1.2({0x1024c1c80, 0x14000980720})
       >       /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/testing/testing.go:1734 +0x1ac
       > testing.tRunner.func1()
       >     /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/testing/testing.go:1737 +0x334
       > panic({0x1024c1c80?, 0x14000980720?})
       >       /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/runtime/panic.go:792 +0x124
       > net/http/httptest.newLocalListener()
       >   /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/net/http/httptest/server.go:71 +0xdc
       > net/http/httptest.NewUnstartedServer(...)
       >     /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/net/http/httptest/server.go:119
       > net/http/httptest.NewServer({0x1028aaaa0, 0x140000b5500})
       >  /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/net/http/httptest/server.go:106 +0x28
       > gitlab.com/gitlab-org/gitlab-runner/commands.TestRestrictHTTPMethods.func1(0x14000623dc0)
       >    /private/tmp/nix-build-gitlab-runner-17.2.0.drv-0/source/commands/builds_helper_test.go:228 +0x150
       > testing.tRunner(0x14000623dc0, 0x140000b54c0)
       >      /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/testing/testing.go:1792 +0xe4
       > created by testing.(*T).Run in goroutine 51
       >  /nix/store/jp3z5jp9gaxsw7fdzbqn29aabmrxq62j-go-1.24.1/share/go/src/testing/testing.go:1851 +0x374
       > FAIL gitlab.com/gitlab-org/gitlab-runner/commands    0.536s
       > FAIL
       For full logs, run 'nix log /nix/store/8gdxv2ircgfim23sl0ix465jwkr8mm36-gitlab-runner-17.2.0.drv'.
```
I don't see any successful existing builds in Hydra either.

- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.gitlab-runner.aarch64-darwin
- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.gitlab-runner.x86_64-darwin

It seems like Darwin builds have been broken for awhile now.
