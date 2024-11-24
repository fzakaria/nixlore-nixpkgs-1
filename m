From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [Backport release-24.05] chromium: fetch src, {ungoogled-,}chromium,chromedriver: 130.0.6723.116 -> 131.0.6778.85, chromedriver: build from source
Date: Sun, 24 Nov 2024 14:11:12 +0000
Message-ID: <357925.c2496024939@nixpkgs.nixlore.dev>
In-Reply-To: <357925@nixpkgs.nixlore.dev>
References: <357925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357925#issuecomment-2496024939
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 357925`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- itch

  :x: 1 package failed to build:

- single-file-cli

  :white_check_mark: 87 packages built:

- affine
- antares
- aws-azure-login
- bilibili
- bitwarden-desktop
- bitwarden-directory-connector
- blockbench
- breitbandmessung
- bruno
- camunda-modeler
- chatd
- chromedriver
- chromium
- chromium.sandbox
- drawio
- drawio-headless
- electron
- electron_32
- electron_33
- element-desktop
- element-desktop-wayland
- fast-cli
- fcast-receiver
- feishin
- freetube
- geogebra6
- grafana-kiosk
- headset
- heroic
- heroic-unwrapped
- jitsi-meet-electron
- koodo-reader
- mattermost-desktop
- mermaid-cli
- mermaid-filter
- morgen
- nix-tour
- obsidian
- open-stage-control
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- percollate
- playwright-test
- podman-desktop
- pritunl-client
- protonmail-desktop
- puppeteer-cli
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- r2modman
- redisinsight
- revolt-desktop
- ride
- selendroid
- selenium-server-standalone
- sharedown
- sitespeed-io
- siyuan
- standardnotes
- stretchly
- super-productivity
- teams-for-linux
- terra-station
- tetrio-desktop
- thedesk
- threema-desktop
- uhk-agent
- uhk-udev-rules
- uivonim
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vesktop
- vhs
- vieb
- wayback
- webcord
- webcord-vencord
- webtorrent_desktop
- youtube-music
- ytdownloader
- ytmdesktop

---

`single-file-cli` is failing because our version strings don't quite match upstream. This is something I was aware, I just didn't expect something to rely on it that badly.

Relevant build/test error logs:
```
single-file-core/vendor/zip/zip.min.js → lib/single-file-zip.min.js...
created lib/single-file-zip.min.js in 5.8s
patching script interpreter paths in ./single-file
./single-file: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/if6aqyl3sl0hz14a12mndj35swb1mcwi-nodejs-20.17.0/bin/node"
Finished npmBuildHook
buildPhase completed in 54 seconds
Running phase: checkPhase
Serving HTTP on 127.0.0.1 port 8000 (http://127.0.0.1:8000/) ...
session not created
from unknown error: unrecognized Blink revision: 131.0.6778.85 URL: http://127.0.0.1:8000
Stack: SessionNotCreatedError: session not created
from unknown error: unrecognized Blink revision: 131.0.6778.85
    at Object.throwDecodedError (/build/source/node_modules/selenium-webdriver/lib/error.js:524:15)
    at parseHttpResponse (/build/source/node_modules/selenium-webdriver/lib/http.js:601:13)
    at Executor.execute (/build/source/node_modules/selenium-webdriver/lib/http.js:529:28)
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)

node:internal/process/promises:391
    triggerUncaughtException(err, true /* fromPromise */);
    ^

SessionNotCreatedError: session not created
from unknown error: unrecognized Blink revision: 131.0.6778.85
    at Object.throwDecodedError (/build/source/node_modules/selenium-webdriver/lib/error.js:524:15)
    at parseHttpResponse (/build/source/node_modules/selenium-webdriver/lib/http.js:601:13)
    at Executor.execute (/build/source/node_modules/selenium-webdriver/lib/http.js:529:28)
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5) {
  remoteStacktrace: '#0 0x5555560e262e base::debug::StackTrace::StackTrace()\n' +
    '#1 0x555555be9cf1 Status::Status()\n' +
    '#2 0x555555bbe4f7 BrowserInfo::ParseBlinkVersionString()\n' +
    '#3 0x555555bbe234 BrowserInfo::ParseBrowserInfo()\n' +
    '#4 0x555555bbdd77 BrowserInfo::ParseBrowserInfo()\n' +
    '#5 0x555555bd7842 DevToolsHttpClient::Init()\n' +
    '#6 0x555555c231d7 (anonymous namespace)::WaitForDevToolsAndCheckVersion()\n' +
    '#7 0x555555c1f1c2 (anonymous namespace)::LaunchDesktopChrome()\n' +
    '#8 0x555555c19bc3 LaunchChrome()\n' +
    '#9 0x555555c64b0c (anonymous namespace)::InitSessionHelper()\n' +
    '#10 0x555555c64136 ExecuteInitSession()\n' +
    '#11 0x555555c57b13 base::internal::Invoker<>::Run()\n' +
    '#12 0x555555c2741d _ZN12_GLOBAL__N_136ExecuteSessionCommandOnSessionThreadEPKcRKNSt4__Cr12basic_stringIcNS2_11char_traitsIcEENS2_9allocatorIcEEEERKN4base17RepeatingCallbackIF6StatusP7SessionRKNSB_5Value4DictE
PNS2_10unique_ptrISG_NS2_14default_deleteISG_EEEEEEEbbSJ_13scoped_refptrINSB_22SingleThreadTaskRunnerEERKNSC_IFvRKSD_SN_SA_bEEERKNSC_IFvvEEE.00738819ce408aa52811629e05e5035a\n' +
    '#13 0x555555c2813e base::internal::Invoker<>::RunOnce()\n' +
    '#14 0x5555560b6e31 base::TaskAnnotator::RunTaskImpl()\n' +
    '#15 0x5555560ba217 base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWorkImpl()\n' +
    '#16 0x5555560b9c58 base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWork()\n' +
    '#17 0x5555560ba6d5 base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::DoWork()\n' +
    '#18 0x5555560a878b base::MessagePumpDefault::Run()\n' +
    '#19 0x5555560baa8e base::sequence_manager::internal::ThreadControllerWithMessagePumpImpl::Run()\n' +
    '#20 0x555556093475 base::RunLoop::Run()\n' +
    '#21 0x5555560d2e88 base::Thread::Run()\n' +
    '#22 0x5555560d30a6 base::Thread::ThreadMain()\n' +
    '#23 0x5555560e13ec _ZN4base12_GLOBAL__N_110ThreadFuncEPv.a67435033112019129ad5c28ddc47327\n' +
    '#24 0x7ffff7a2b272 start_thread\n'
}

Node.js v20.17.0
```
```bash
# previously, using the version embedded in the release tarball
# chromedriver --version
ChromeDriver 130.0.6723.91 (53ac076783696778ecc8f360ea31765c29c240ad-refs/branch-heads/6723@{#1517})

# now, fetching source from git
# chromedriver --version
ChromeDriver 131.0.6778.85 (131.0.6778.85-refs/heads/master@{#0})
```
https://github.com/NixOS/nixpkgs/blob/55fdcb49106611797365cb05519d8d6e47866202/pkgs/applications/networking/browsers/chromium/common.nix#L382

https://chromium.googlesource.com/chromium/src/+/131.0.6778.85/chrome/test/chromedriver/chrome/browser_info.cc#189

We did not encounter that issue in `nixos-unstable` nor `release-24.11` because of 0a5e4d16668017bb4a36781f04df2c6173251238.

We could cherry-pick that, but given the reason the commit was made no longer applies anyway, we should probably just fix the version embedding, e.g. by writing the true sha `rev` instead of a tag `ref`.
