From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.53.3 -> 3.4.0
Date: Sun, 22 Jun 2025 17:17:10 +0000
Message-ID: <417877.c2994331309@nixpkgs.nixlore.dev>
In-Reply-To: <417877@nixpkgs.nixlore.dev>
References: <417877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417877#issuecomment-2994331309
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#417877](https://github.com/NixOS/nixpkgs/pull/417877)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417877`

Logs: https://github.com/FKouhai/nixpkgs-review-gha/actions/runs/15808765533

---
### `x86_64-linux` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- git-team
- go-mockery
- go-mockery_2
- opencloud

---
### `aarch64-linux` (sandbox = true)

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- git-team
- go-mockery
- go-mockery_2
- opencloud

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- go-mockery
- opencloud

  :white_check_mark: 2 packages built:

- git-team
- go-mockery_2

---

Error logs: `x86_64-darwin`

go-mockery
<pre>        	Error:      	Received unexpected error:
        	            	exit status 1
        	Test:       	TestRemoteTemplates/schema_validation_OK
        	Messages:   	2025-06-22T16:56:04.474993000Z INF Starting mockery config-file=test/TestRemoteTemplates/schema_validation_OK/.mockery.yml version=v0.0.0-dev
        	            	2025-06-22T16:56:04.475130000Z INF Parsing configured packages... version=v0.0.0-dev
        	            	2025-06-22T16:56:04.954595000Z INF Done parsing configured packages. version=v0.0.0-dev
        	            	2025-06-22T16:56:04.955303000Z INF adding interface to collection collection=test/TestRemoteTemplates/schema_validation_OK/out.txt interface=Exercise package-path=github.com/vektra/mockery/v3/internal/fixtures/template_exercise version=v0.0.0-dev
        	            	2025-06-22T16:56:04.956125000Z INF Executing template file=test/TestRemoteTemplates/schema_validation_OK/out.txt version=v0.0.0-dev
        	            	2025-06-22T16:56:04.956789000Z ERR failed to download file error="Get \"http://127.0.0.1:49219/template.templ\": dial tcp 127.0.0.1:49219: connect: operation not permitted" file=test/TestRemoteTemplates/schema_validation_OK/out.txt schema=http://127.0.0.1:49219/template.templ.schema.json template=http://127.0.0.1:49219/template.templ version=v0.0.0-dev
        	            	2025-06-22T16:56:04.956875000Z ERR could not download template file=test/TestRemoteTemplates/schema_validation_OK/out.txt schema=http://127.0.0.1:49219/template.templ.schema.json template=http://127.0.0.1:49219/template.templ version=v0.0.0-dev
        	            	2025-06-22T16:56:04.956906000Z ERR could not get template file=test/TestRemoteTemplates/schema_validation_OK/out.txt schema=http://127.0.0.1:49219/template.templ.schema.json template=http://127.0.0.1:49219/template.templ version=v0.0.0-dev
        	            	2025-06-22T16:56:04.956941000Z FTL app failed error="getting template: downloading template: downloading template: downloading url: downloading file: Get \"http://127.0.0.1:49219/template.templ\": dial tcp 127.0.0.1:49219: connect: operation not permitted" version=v0.0.0-dev
        	            	exit status 1
    --- FAIL: TestRemoteTemplates/schema_validation_OK (1.28s)

=== FAIL: e2e/test_remote_templates TestRemoteTemplates (2.06s)

DONE 5 tests, 2 failures in 2.085s
task: Failed to run task "test.ci": exit status 1
</pre>

opencloud
<pre>------------------------------

Summarizing 5 Failures:
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity simple should match the expected activities
  /nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity two activities on same resource should match the expected activities
  /nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity debounces activities
  /nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity adheres to the MaxActivities setting
  /nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer Activities combines multiple batches
  /nix/store/n0gqcdpdk0ap2ikasi36r0szwpk2g35q-go-1.24.4/share/go/src/runtime/panic.go:262

Ran 5 of 5 Specs in 1.008 seconds
FAIL! -- 0 Passed | 5 Failed | 0 Pending | 0 Skipped
--- FAIL: TestService (1.01s)
FAIL
FAIL	github.com/opencloud-eu/opencloud/services/activitylog/pkg/service	1.039s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- opencloud

  :white_check_mark: 3 packages built:

- git-team
- go-mockery
- go-mockery_2

---

Error logs: `aarch64-darwin`

opencloud
<pre>------------------------------

Summarizing 5 Failures:
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity simple should match the expected activities
  /nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a noop debouncer AddActivity two activities on same resource should match the expected activities
  /nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity debounces activities
  /nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer addActivity adheres to the MaxActivities setting
  /nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/runtime/panic.go:262
  [PANICKED!] ActivitylogService [JustBeforeEach] with a debouncing debouncer Activities combines multiple batches
  /nix/store/rq7irijkj3nhapmjcv9d96xgkisj55x2-go-1.24.4/share/go/src/runtime/panic.go:262

Ran 5 of 5 Specs in 1.008 seconds
FAIL! -- 0 Passed | 5 Failed | 0 Pending | 0 Skipped
--- FAIL: TestService (1.01s)
FAIL
FAIL	github.com/opencloud-eu/opencloud/services/activitylog/pkg/service	1.031s
FAIL</pre>
