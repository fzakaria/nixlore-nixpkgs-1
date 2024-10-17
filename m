From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Thu, 17 Oct 2024 01:00:38 +0000
Message-ID: <326372.c2418271748@nixpkgs.nixlore.dev>
In-Reply-To: <326372@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#issuecomment-2418271748
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly on latest `nixos-unstable` Hydra fails to build it:

https://hydra.nixos.org/build/274719893

```
Running phase: checkPhase
--- FAIL: TestCmd_Wait (0.01s)
    --- FAIL: TestCmd_Wait/wait_error (0.00s)
        cmd_test.go:133: expected error but got none
{"level":"debug","logger":"echo.stdout","msg":"Hello World"}
FAIL
FAIL    github.com/gotenberg/gotenberg/v8/pkg/gotenberg 11.052s
FAIL
```

---

On a slow PC, it fails for me too, but with another error message:

```
Running phase: checkPhase
ok      github.com/gotenberg/gotenberg/v8/pkg/gotenberg 11.481s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/api       0.341s
--- FAIL: TestChromiumBrowser_Start (10.12s)
    --- FAIL: TestChromiumBrowser_Start/successful_start (5.05s)
        browser_test.go:101: expected no error but got: run exec allocator: websocket url timeout reached
    --- FAIL: TestChromiumBrowser_Start/all_browser_arguments (5.06s)
        browser_test.go:101: expected no error but got: run exec allocator: websocket url timeout reached
--- FAIL: TestChromiumBrowser_Healthy (6.24s)
    --- FAIL: TestChromiumBrowser_Healthy/healthy_browser (5.07s)
        browser_test.go:220: setup error: run exec allocator: websocket url timeout reached
FAIL
FAIL    github.com/gotenberg/gotenberg/v8/pkg/modules/chromium  26.653s
FAIL
error: builder for '/nix/store/vnxyn579m9shpfilbm4i75i6c08yc767-gotenberg-8.9.1.drv' failed with exit code 1
```

On a fast PC, it builds:

```
Running phase: checkPhase
ok      github.com/gotenberg/gotenberg/v8/pkg/gotenberg 11.013s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/api       0.218s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/chromium  1.105s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/exiftool  0.527s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/libreoffice       0.004s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/libreoffice/api   11.405s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/libreoffice/pdfengine     0.004s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/logging   0.003s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/pdfcpu    0.012s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/pdfengines        0.003s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/pdftk     0.435s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/prometheus        0.004s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/qpdf      0.016s
ok      github.com/gotenberg/gotenberg/v8/pkg/modules/webhook   0.007s
checkPhase completed in 42 seconds
```
