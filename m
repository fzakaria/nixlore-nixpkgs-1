From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mihomo-party: init at 1.4.5
Date: Wed, 02 Oct 2024 13:04:42 +0000
Message-ID: <345189.c2388596177@nixpkgs.nixlore.dev>
In-Reply-To: <345189@nixpkgs.nixlore.dev>
References: <345189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345189#issuecomment-2388596177
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running the application on a different machine, with X11 and a different graphics card. It failed with another error, `应用初始化失败: Error: no such file or directory (os error 2)`.
```
[nix-shell:~/.cache/nixpkgs-review/pr-345189]$ ./results/mihomo-party/bin/mihomo-party
(node:105663) UnhandledPromiseRejectionWarning: Error: No such file or directory (os error 2)
    at disableSysProxy (/nix/store/c4hmw1sfl533dn117asncqaqk09kfpyw-mihomo-party-1.4.1/mihomo-party/resources/app.asar/out/main/index.js:1312:14)
    at triggerSysProxy (/nix/store/c4hmw1sfl533dn117asncqaqk09kfpyw-mihomo-party-1.4.1/mihomo-party/resources/app.asar/out/main/index.js:1256:13)
    at App.<anonymous> (/nix/store/c4hmw1sfl533dn117asncqaqk09kfpyw-mihomo-party-1.4.1/mihomo-party/resources/app.asar/out/main/index.js:4226:3)
    at App.emit (node:events:519:28)
    at /nix/store/c4hmw1sfl533dn117asncqaqk09kfpyw-mihomo-party-1.4.1/mihomo-party/resources/app.asar/out/main/index.js:4242:20
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
(Use `mihomo-party --trace-warnings ...` to show where the warning was created)
(node:105663) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 3)

┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅
     Sub-Store -- v2.14.385
┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅

[sub-store] INFO: [BACKEND] :::38324
```
strace seems to suggest it's looking for some flatpak related stuff through a relative path:
```
[nix-shell:~/.cache/nixpkgs-review/pr-345189/results/mihomo-party/bin]$ strace -e trace=file ./mihomo-party
...
access("/.flatpak-info", F_OK)          = -1 ENOENT (No such file or directory)
```
