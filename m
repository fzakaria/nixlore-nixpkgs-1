From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mermaid-cli not functional - possibly missing dependencies
Date: Tue, 10 Feb 2026 19:57:00 +0000
Message-ID: <335148.c3880379421@nixpkgs.nixlore.dev>
In-Reply-To: <335148@nixpkgs.nixlore.dev>
References: <335148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335148#issuecomment-3880379421
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've run into another variant:

...process_memory_range.cc:75] read out of range
```
Error: Failed to launch the browser process!
[0210/204846.422841:ERROR:third_party/crashpad/crashpad/util/process/process_memory_range.cc:75] read out of range


TROUBLESHOOTING: https://pptr.dev/troubleshooting

    at ChildProcess.onClose (file:///nix/store/qff3332q7hx7n40719msaqnbhjwxqwii-mermaid-cli-10.9.0/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/@puppeteer/browsers/lib/esm/launch.js:253:24)
    at ChildProcess.emit (node:events:536:35)
    at ChildProcess._handle.onexit (node:internal/child_process:293:12)
```
(while this may mention memory, my workstation should not have run out, at least.)

this used to work for me before (on dynamic `<nixpkgs>`, but now setting `PUPPETEER_EXECUTABLE_PATH=$(which chromium)` or trying a few nixpkgs stable pins for my shell with `mermaid-cli` and `chromium` seemed not to fix it.
