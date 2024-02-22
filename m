From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: init at 1.1.49
Date: Thu, 22 Feb 2024 20:26:25 +0000
Message-ID: <283878.c1960254369@nixpkgs.nixlore.dev>
In-Reply-To: <283878@nixpkgs.nixlore.dev>
References: <283878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283878#issuecomment-1960254369
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 283878` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- single-file-cli

here are logs
```
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: checkPhase
Serving HTTP on 127.0.0.1 port 8000 (http://127.0.0.1:8000/) ...
127.0.0.1 - - [22/Feb/2024 20:22:54] "GET / HTTP/1.1" 200 -
Browsing context has been discarded URL: http://127.0.0.1:8000
Stack: NoSuchWindowError: Browsing context has been discarded
    at Object.throwDecodedError (/build/source/node_modules/selenium-webdriver/lib/error.js:524:15)
    at parseHttpResponse (/build/source/node_modules/selenium-webdriver/lib/http.js:601:13)
    at Executor.execute (/build/source/node_modules/selenium-webdriver/lib/http.js:529:28)
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
    at async thenableWebDriverProxy.execute (/build/source/node_modules/selenium-webdriver/lib/webdriver.js:745:17)
    at async getPageData (/build/source/back-ends/webdriver-gecko.js:115:3)
    at async exports.getPageData (/build/source/back-ends/webdriver-gecko.js:41:10)
    at async capturePage (/build/source/single-file-cli-api.js:256:20)
    at async runNextTask (/build/source/single-file-cli-api.js:176:20)
    at async Promise.all (index 0)

```
```
 nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.16, NixOS, 24.05 (Uakari), 24.05.20240222.278dcd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/kirillvr/.cache/nixpkgs-review/pr-283878-1/nixpkgs`

```
