From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacectl: 1.14.3 -> 1.14.4
Date: Fri, 11 Jul 2025 19:39:15 +0000
Message-ID: <422411.c3063554838@nixpkgs.nixlore.dev>
In-Reply-To: <422411@nixpkgs.nixlore.dev>
References: <422411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422411#issuecomment-3063554838
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422411`
Commit: `537d2669ca4630e9aaa9acff15f406290528ce25`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spacectl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spacectl

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- spacectl

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- spacectl

---

Error logs: `x86_64-darwin`

spacectl
<pre>
goroutine 17 [running]:
net/http/httptest.newLocalListener()
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x3b54ae0, 0xc000206050})
	/nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/spacelift-io/spacectl/client/session.TestFromEnvironment.func1.2.1()
	/private/tmp/nix-build-spacectl-1.14.4.drv-0/source/client/session/from_environment_test.go:52 +0x85
github.com/franela/goblin.runIt.func1.1()
	/private/tmp/nix-build-spacectl-1.14.4.drv-0/source/vendor/github.com/franela/goblin/goblin.go:232 +0x13
github.com/franela/goblin.timeTrack(0xc00007e360, 0xc00006a7a8)
	/private/tmp/nix-build-spacectl-1.14.4.drv-0/source/vendor/github.com/franela/goblin/goblin.go:355 +0x6b
github.com/franela/goblin.runIt.func1(0xc000212000)
	/private/tmp/nix-build-spacectl-1.14.4.drv-0/source/vendor/github.com/franela/goblin/goblin.go:232 +0x6e
created by github.com/franela/goblin.runIt in goroutine 7
	/private/tmp/nix-build-spacectl-1.14.4.drv-0/source/vendor/github.com/franela/goblin/goblin.go:229 +0x312
FAIL	github.com/spacelift-io/spacectl/client/session	0.498s
FAIL</pre>

---

Error logs: `aarch64-darwin`

spacectl
<pre>
goroutine 21 [running]:
net/http/httptest.newLocalListener()
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x10271f740, 0x140000a66d0})
	/nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/spacelift-io/spacectl/client/session.TestFromEnvironment.func1.2.1()
	/private/tmp/nix-build-spacectl-1.14.4.drv-1/source/client/session/from_environment_test.go:52 +0x7c
github.com/franela/goblin.runIt.func1.1()
	/private/tmp/nix-build-spacectl-1.14.4.drv-1/source/vendor/github.com/franela/goblin/goblin.go:232 +0x24
github.com/franela/goblin.timeTrack(0x140000ba2a0, 0x14000068f98)
	/private/tmp/nix-build-spacectl-1.14.4.drv-1/source/vendor/github.com/franela/goblin/goblin.go:355 +0x68
github.com/franela/goblin.runIt.func1(0x140000965b0)
	/private/tmp/nix-build-spacectl-1.14.4.drv-1/source/vendor/github.com/franela/goblin/goblin.go:232 +0x68
created by github.com/franela/goblin.runIt in goroutine 19
	/private/tmp/nix-build-spacectl-1.14.4.drv-1/source/vendor/github.com/franela/goblin/goblin.go:229 +0x338
FAIL	github.com/spacelift-io/spacectl/client/session	0.351s
FAIL</pre>

---

for me it fails for both darwin platforms... even though ofborg builds fine. Is this a sandbox issue?
