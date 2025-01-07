From: "starptr" <starptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mermaid-cli not functional - possibly missing dependencies
Date: Tue, 07 Jan 2025 23:36:27 +0000
Message-ID: <335148.c2576426515@nixpkgs.nixlore.dev>
In-Reply-To: <335148@nixpkgs.nixlore.dev>
References: <335148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335148#issuecomment-2576426515
X-GitHub-Login: starptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a slightly different error where it fails to find Chromium.
```
[nix-shell:~/.cache]$ mmdc

No input file specified, reading from stdin. If you want to specify an input file, please use `-i <input>.` You can use `-i -` to read from stdin and to suppress this warning.


Error: Could not find Chromium (rev. 1108766). This can occur if either
 1. you did not perform an installation before running the script (e.g. `npm install`) or
 2. your cache path is incorrectly configured (which is: /Users/yuto/.cache/puppeteer).
For (2), check out our guide on configuring puppeteer at https://pptr.dev/guides/configuration.
    at ChromeLauncher.resolveExecutablePath (file:///nix/store/jga5fg35rzqpl2q3f288kqkngan0wqsa-mermaid-cli-10.9.0/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/puppeteer-core/lib/esm/puppeteer/node/ProductLauncher.js:263:27)
    at ChromeLauncher.executablePath (file:///nix/store/jga5fg35rzqpl2q3f288kqkngan0wqsa-mermaid-cli-10.9.0/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/puppeteer-core/lib/esm/puppeteer/node/ChromeLauncher.js:176:25)
    at ChromeLauncher.computeLaunchArguments (file:///nix/store/jga5fg35rzqpl2q3f288kqkngan0wqsa-mermaid-cli-10.9.0/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/puppeteer-core/lib/esm/puppeteer/node/ChromeLauncher.js:93:37)
    at async ChromeLauncher.launch (file:///nix/store/jga5fg35rzqpl2q3f288kqkngan0wqsa-mermaid-cli-10.9.0/lib/node_modules/@mermaid-js/mermaid-cli/node_modules/puppeteer-core/lib/esm/puppeteer/node/ProductLauncher.js:57:28)
    at async run (file:///nix/store/jga5fg35rzqpl2q3f288kqkngan0wqsa-mermaid-cli-10.9.0/lib/node_modules/@mermaid-js/mermaid-cli/src/index.js:416:19)
    at async cli (file:///nix/store/jga5fg35rzqpl2q3f288kqkngan0wqsa-mermaid-cli-10.9.0/lib/node_modules/@mermaid-js/mermaid-cli/src/index.js:192:3)
```
I'm also finding it strange that my cache path is an impure directory. Is that expected? I don't have any Puppeteer configuration files going up the filesystem tree.
