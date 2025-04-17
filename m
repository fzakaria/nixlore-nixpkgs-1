From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playwright-driver: Can't find webkit
Date: Thu, 17 Apr 2025 04:45:23 +0000
Message-ID: <398324.c2811726411@nixpkgs.nixlore.dev>
In-Reply-To: <398324@nixpkgs.nixlore.dev>
References: <398324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398324#issuecomment-2811726411
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say webkit is not supported on linux at the moment.
You can fix path problem with `export PLAYWRIGHT_HOST_PLATFORM_OVERRIDE="ubuntu-24.04"` this will start webkit in headless mode but most probably crash on test run.

The root cause of bug is that playwright consider NixOS as ubuntu 20.04 https://github.com/microsoft/playwright/blob/0109882a66cebe7e5875fbeda8f671d511057a15/packages/playwright-core/src/server/utils/hostPlatform.ts#L111 and webkit has override for this OS https://github.com/microsoft/playwright/blob/0109882a66cebe7e5875fbeda8f671d511057a15/packages/playwright-core/browsers.json#L55 thus it uses the special path https://github.com/microsoft/playwright/blob/0109882a66cebe7e5875fbeda8f671d511057a15/packages/playwright-core/src/server/registry/index.ts#L455-L457

Debug output
<pre>

DEBUG=pw:browser playwright test --project=webkit

Running 25 tests using 4 workers

  ✘  1 [webkit] › tests/integration.spec.ts:19:7 › New Todo › should allow me to add todo items (5.4s)
  ✘  2 [webkit] › tests/integration.spec.ts:44:7 › New Todo › should clear text input field when an item is added (5.0s)
  ✘  3 [webkit] › tests/integration.spec.ts:57:7 › New Todo › should append new items to the bottom of the list (5.3s)
Skipping host requirements validation logic because `PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS` env variable is set.
Skipping host requirements validation logic because `PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS` env variable is set.
  pw:browser <launching> /nix/store/3yp5dgwcnmkbnpm5f765wa9gv5hg6sgb-playwright-browsers/webkit-2123/pw_run.sh --inspector-pipe --headless --no-startup-window +0ms
  pw:browser <launching> /nix/store/3yp5dgwcnmkbnpm5f765wa9gv5hg6sgb-playwright-browsers/webkit-2123/pw_run.sh --inspector-pipe --headless --no-startup-window +0ms
  pw:browser <launched> pid=24103 +3ms
  ✘  4 [webkit] › tests/integration.spec.ts:72:7 › New Todo › should show #main and #footer when items added (5.3s)
  pw:browser <launched> pid=24102 +5ms
Skipping host requirements validation logic because `PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS` env variable is set.
  pw:browser <launching> /nix/store/3yp5dgwcnmkbnpm5f765wa9gv5hg6sgb-playwright-browsers/webkit-2123/pw_run.sh --inspector-pipe --headless --no-startup-window +0ms
  pw:browser <launched> pid=24129 +2ms
Skipping host requirements validation logic because `PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS` env variable is set.
  pw:browser <launching> /nix/store/3yp5dgwcnmkbnpm5f765wa9gv5hg6sgb-playwright-browsers/webkit-2123/pw_run.sh --inspector-pipe --headless --no-startup-window +0ms
  pw:browser <launched> pid=24136 +1ms
  pw:browser [pid=24103][err]  +59ms
  pw:browser [pid=24103][err] ** (MiniBrowser:24120): CRITICAL **: 12:57:58.664: WebKitWebView is-controlled-by-automation set but automation is not allowed in the context, falling back to default session. +0ms
  pw:browser [pid=24102][err]  +62ms
  pw:browser [pid=24102][err] ** (MiniBrowser:24115): CRITICAL **: 12:57:58.668: WebKitWebView is-controlled-by-automation set but automation is not allowed in the context, falling back to default session. +0ms
  pw:browser [pid=24129][err]  +63ms
  pw:browser [pid=24129][err] ** (MiniBrowser:24135): CRITICAL **: 12:57:58.678: WebKitWebView is-controlled-by-automation set but automation is not allowed in the context, falling back to default session. +0ms
  pw:browser [pid=24136][err]  +63ms
  pw:browser [pid=24136][err] ** (MiniBrowser:24144): CRITICAL **: 12:57:58.681: WebKitWebView is-controlled-by-automation set but automation is not allowed in the context, falling back to default session. +0ms
  pw:browser [pid=24102] <gracefully close start> +5s
  pw:browser [pid=24102] <process did exit: exitCode=0, signal=null> +17ms
  pw:browser [pid=24102] starting temporary directories cleanup +0ms
  pw:browser [pid=24102] finished temporary directories cleanup +2ms
  pw:browser [pid=24102] <gracefully close end> +0ms
  pw:browser [pid=24136] <gracefully close start> +5s

</pre>
