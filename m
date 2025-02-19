From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Wed, 19 Feb 2025 20:04:58 +0000
Message-ID: <362637.c2669645182@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2669645182
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me on x86_64-darwin, don't know where it would differ for `aarch64`.

Can you perhaps run the build with `--keep-failed` (to keep the build tree in a temporary directory inside `/tmp`) and share the structure of `src/node/desktop/out` (if it even exists)?

The contents of `src/node/desktop/CMakeFiles/electron_build.dir/build.make` might also help.

Btw this is what's supposed to happen after it failed for you:
```
BUILD SUCCESSFUL
Total time: 3 minutes 11 seconds
[100%] Built target gwt_build
[100%] Building desktop (Electron x86_64)

> rstudio@99.9.9 package
> electron-forge package
...
```
