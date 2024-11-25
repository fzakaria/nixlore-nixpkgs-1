From: "synq" <synq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: 6.0.4 -> 6.3.3
Date: Mon, 25 Nov 2024 09:18:23 +0000
Message-ID: <358194.c2497370863@nixpkgs.nixlore.dev>
In-Reply-To: <358194@nixpkgs.nixlore.dev>
References: <358194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358194#issuecomment-2497370863
X-GitHub-Login: synq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem is that the test fails on this:
```
server # [  235.543401] peertube[877]: node:internal/errors:496
server # [  235.563965] peertube[877]:     ErrorCaptureStackTrace(err);
server # [  235.567887] peertube[877]:     ^
server # [  235.574601] peertube[877]: Error [ERR_MODULE_NOT_FOUND]: Cannot find package '@peertube/peer>
server # [  235.579849] peertube[877]:     at new NodeError (node:internal/errors:405:5)
server # [  235.584877] peertube[877]:     at packageResolve (node:internal/modules/esm/resolve:916:9)
server # [  235.590518] peertube[877]:     at moduleResolve (node:internal/modules/esm/resolve:973:20)
server # [  235.594392] peertube[877]:     at defaultResolve (node:internal/modules/esm/resolve:1206:11)
server # [  235.598478] peertube[877]:     at ModuleLoader.defaultResolve (node:internal/modules/esm/loa>
server # [  235.601779] peertube[877]:     at ModuleLoader.resolve (node:internal/modules/esm/loader:373>
server # [  235.604889] peertube[877]:     at ModuleLoader.getModuleJob (node:internal/modules/esm/loade>
server # [  235.609638] peertube[877]:     at ModuleWrap.<anonymous> (node:internal/modules/esm/module_j>
server # [  235.612933] peertube[877]:     at link (node:internal/modules/esm/module_job:75:36) {
server # [  235.615966] peertube[877]:   code: 'ERR_MODULE_NOT_FOUND'
server # [  235.621379] peertube[877]: }
server # [  235.625732] peertube[877]: Node.js v18.20.5
```
