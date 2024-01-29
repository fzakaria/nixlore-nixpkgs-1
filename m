From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: init at 1.1.49
Date: Mon, 29 Jan 2024 15:37:40 +0000
Message-ID: <283878.c1914953818@nixpkgs.nixlore.dev>
In-Reply-To: <283878@nixpkgs.nixlore.dev>
References: <283878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283878#issuecomment-1914953818
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Happy to, though this is a web scraper, so I assume the sandbox would make any tests fail.

You're right, it probably will fail, my bad.

> > Can you provide sample command to execute and test it works?

> Yes -- in the package itself, as a comment? Or here?

Just an example command to pass inside shell of  `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`, here as comment will be ok

> Any errors?

I'm testing on remote aarch64 VM and got this
```shell
$ single-file --back-end jsdom "https://github.com" test.html
Class extends value undefined is not a constructor or null URL: https://github.com
Stack: TypeError: Class extends value undefined is not a constructor or null
    at eval (eval at getPageData (/nix/store/h6h2yb89by5daywr2imrzhg90gkkqngz-single-file-cli-1.1.49/lib/node_modules/single-file-cli/back-ends/jsdom.js:76:6), <anonymous>:1:3173)
    at eval (eval at getPageData (/nix/store/h6h2yb89by5daywr2imrzhg90gkkqngz-single-file-cli-1.1.49/lib/node_modules/single-file-cli/back-ends/jsdom.js:76:6), <anonymous>:1:243)
    at eval (eval at getPageData (/nix/store/h6h2yb89by5daywr2imrzhg90gkkqngz-single-file-cli-1.1.49/lib/node_modules/single-file-cli/back-ends/jsdom.js:76:6), <anonymous>:1:314)
    at eval (<anonymous>)
    at getPageData (/nix/store/h6h2yb89by5daywr2imrzhg90gkkqngz-single-file-cli-1.1.49/lib/node_modules/single-file-cli/back-ends/jsdom.js:76:6)
    at async exports.getPageData (/nix/store/h6h2yb89by5daywr2imrzhg90gkkqngz-single-file-cli-1.1.49/lib/node_modules/single-file-cli/back-ends/jsdom.js:39:10)
    at async capturePage (/nix/store/h6h2yb89by5daywr2imrzhg90gkkqngz-single-file-cli-1.1.49/lib/node_modules/single-file-cli/single-file-cli-api.js:256:20)
    at async runNextTask (/nix/store/h6h2yb89by5daywr2imrzhg90gkkqngz-single-file-cli-1.1.49/lib/node_modules/single-file-cli/single-file-cli-api.js:176:20)
    at async Promise.all (index 0)
    at async capture (/nix/store/h6h2yb89by5daywr2imrzhg90gkkqngz-single-file-cli-1.1.49/lib/node_modules/single-file-cli/single-file-cli-api.js:127:2)
```
i've tried
```shell
$ single-file --back-end playwright-chromium --browser-headless "https://github.com" test.html
Cannot find module 'playwright'
Require stack:
- /nix/store/h6h2yb89by5daywr2imrzhg90gkkqngz-single-file-cli-1.1.49/lib/node_modules/single-file-cli/back-ends/playwright-chromium.js
- /nix/store/h6h2yb89by5daywr2imrzhg90gkkqngz-single-file-cli-1.1.49/lib/node_modules/single-file-cli/single-file-cli-api.js
- /nix/store/h6h2yb89by5daywr2imrzhg90gkkqngz-single-file-cli-1.1.49/lib/node_modules/single-file-cli/single-file
```
As mentioned, this is environment without desktop/X/wayland, but chromium is installed
