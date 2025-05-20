From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] gitlab: 17.11.2 -> 18.0.0; move to pkgs/by-name
Date: Tue, 20 May 2025 22:18:48 +0000
Message-ID: <409198.c2895960158@nixpkgs.nixlore.dev>
In-Reply-To: <409198@nixpkgs.nixlore.dev>
References: <409198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409198#issuecomment-2895960158
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409198`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15148728618

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409198-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lp1ibffnib4040pfyx0m6fk5cn3w8q14-gitaly-18.0.0 \
  /nix/store/v2sn56sgni5r6z6i9ssgkfzfa6mwpi6v-gitlab-pages-18.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-409198-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6m6cxjx1f3j4y8gi3dwaggp17105fq1r-gitlab-pages-18.0.0
```
---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gitlab-elasticsearch-indexer

  :white_check_mark: 2 packages built:

- gitaly
- gitlab-pages

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gitlab-elasticsearch-indexer

  :white_check_mark: 1 package built:

- gitlab-pages

---

Log snippet (from aarch64-darwin):
```
gitlab-elasticsearch-indexer> Running phase: checkPhase
gitlab-elasticsearch-indexer> ok        gitlab.com/gitlab-org/gitlab-elasticsearch-indexer      0.040s
gitlab-elasticsearch-indexer> --- FAIL: TestResolveAWSCredentialsEc2RoleProfiles (0.00s)
gitlab-elasticsearch-indexer> panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
gitlab-elasticsearch-indexer>   panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
gitlab-elasticsearch-indexer> 
gitlab-elasticsearch-indexer> goroutine 26 [running]:
gitlab-elasticsearch-indexer> testing.tRunner.func1.2({0x1017d92c0, 0x14001495cc0})
gitlab-elasticsearch-indexer>   /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/testing/testing.go:1734 +0x1ac
gitlab-elasticsearch-indexer> testing.tRunner.func1()
gitlab-elasticsearch-indexer>   /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/testing/testing.go:1737 +0x334
gitlab-elasticsearch-indexer> panic({0x1017d92c0?, 0x14001495cc0?})
gitlab-elasticsearch-indexer>   /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/runtime/panic.go:792 +0x124
gitlab-elasticsearch-indexer> net/http/httptest.newLocalListener()
gitlab-elasticsearch-indexer>   /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/net/http/httptest/server.go:71 +0xdc
gitlab-elasticsearch-indexer> net/http/httptest.NewUnstartedServer(...)
gitlab-elasticsearch-indexer>   /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/net/http/httptest/server.go:119
gitlab-elasticsearch-indexer> net/http/httptest.NewServer({0x1019f43c0, 0x140014735c0})
gitlab-elasticsearch-indexer>   /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/net/http/httptest/server.go:106 +0x28
gitlab-elasticsearch-indexer> gitlab.com/gitlab-org/gitlab-elasticsearch-indexer/elastic_test.initTestServer({0x1012977e0, 0x14}, 0x0, 0x0)
gitlab-elasticsearch-indexer>   /private/tmp/nix-build-gitlab-elasticsearch-indexer-5.5.1.drv-0/source/elastic/client_test.go:54 +0x8c
gitlab-elasticsearch-indexer> gitlab.com/gitlab-org/gitlab-elasticsearch-indexer/elastic_test.TestResolveAWSCredentialsEc2RoleProfiles(0x14000102fc0?)
gitlab-elasticsearch-indexer>   /private/tmp/nix-build-gitlab-elasticsearch-indexer-5.5.1.drv-0/source/elastic/client_test.go:135 +0x4c
gitlab-elasticsearch-indexer> testing.tRunner(0x14000102fc0, 0x1019ed0c0)
gitlab-elasticsearch-indexer>   /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/testing/testing.go:1792 +0xe4
gitlab-elasticsearch-indexer> created by testing.(*T).Run in goroutine 1
gitlab-elasticsearch-indexer>   /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/testing/testing.go:1851 +0x374
gitlab-elasticsearch-indexer> FAIL      gitlab.com/gitlab-org/gitlab-elasticsearch-indexer/elastic      0.066s
gitlab-elasticsearch-indexer> FAIL
error: builder for '/nix/store/m719hwqmk33rfxqwyp7sdfcdl1f65c3f-gitlab-elasticsearch-indexer-5.5.1.drv' failed with exit code 1;
       last 25 log lines:
       >       panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
       >
       > goroutine 26 [running]:
       > testing.tRunner.func1.2({0x1017d92c0, 0x14001495cc0})
       >   /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/testing/testing.go:1734 +0x1ac
       > testing.tRunner.func1()
       >       /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/testing/testing.go:1737 +0x334
       > panic({0x1017d92c0?, 0x14001495cc0?})
       >         /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/runtime/panic.go:792 +0x124
       > net/http/httptest.newLocalListener()
       >     /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/net/http/httptest/server.go:71 +0xdc
       > net/http/httptest.NewUnstartedServer(...)
       >       /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/net/http/httptest/server.go:119
       > net/http/httptest.NewServer({0x1019f43c0, 0x14001[473](https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15148728618/job/42590547411#step:7:474)5c0})
       >    /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/net/http/httptest/server.go:106 +0x28
       > gitlab.com/gitlab-org/gitlab-elasticsearch-indexer/elastic_test.initTestServer({0x1012977e0, 0x14}, 0x0, 0x0)
       >  /private/tmp/nix-build-gitlab-elasticsearch-indexer-5.5.1.drv-0/source/elastic/client_test.go:54 +0x8c
       > gitlab.com/gitlab-org/gitlab-elasticsearch-indexer/elastic_test.TestResolveAWSCredentialsEc2RoleProfiles(0x14000102fc0?)
       >         /private/tmp/nix-build-gitlab-elasticsearch-indexer-5.5.1.drv-0/source/elastic/client_test.go:135 +0x4c
       > testing.tRunner(0x14000102fc0, 0x1019ed0c0)
       >     /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/testing/testing.go:1792 +0xe4
       > created by testing.(*T).Run in goroutine 1
       >     /nix/store/ps3admpzmc1ryvn9q7sw5xfd94dkrb3f-go-1.24.3/share/go/src/testing/testing.go:1851 +0x374
       > FAIL  gitlab.com/gitlab-org/gitlab-elasticsearch-indexer/elastic      0.066s
       > FAIL
       For full logs, run:
         nix log /nix/store/m719hwqmk33rfxqwyp7sdfcdl1f65c3f-gitlab-elasticsearch-indexer-5.5.1.drv
error: 1 dependencies of derivation '/nix/store/irx1imhlwhxk23syzsa569hbc632vncd-review-shell.drv' failed to build
1 package failed to build:
gitlab-elasticsearch-indexer
```
