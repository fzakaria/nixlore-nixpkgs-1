From: "patmuk" <patmuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logseq: 0.10.9-unstable-2025-03-11 -> 0.10.12, sign binaries on darwin
Date: Thu, 15 May 2025 06:20:49 +0000
Message-ID: <405683.c2882693208@nixpkgs.nixlore.dev>
In-Reply-To: <405683@nixpkgs.nixlore.dev>
References: <405683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405683#issuecomment-2882693208
X-GitHub-Login: patmuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that it works on aarch64-darwin (M3Max).
However, nix run posts this error:
```
08:17:51.200 › set proxy to {:type "system"}
08:17:51.205 › [updater] checking https://update.electronjs.org/logseq/logseq/darwin-arm64/0.10.10
Error occurred in handler for 'main': TypeError [ERR_INVALID_ARG_TYPE]: The "callback" argument must be of type function. Received an instance of Object
    at normalizeExecFileArgs (node:child_process:286:5)
    at execFile (node:child_process:324:40)
    at t.<computed> (node:electron/js2c/node_init:2:2965)
    at /nix/store/nxc09gkffhsyvr5ha7jzdfdbrimg73r4-logseq-0.10.10/Applications/Logseq.app/Contents/Resources/app/node_modules/dugite/build/lib/git-process.js:99:65
    at new Promise (<anonymous>)
    at GitProcess.execTask (/nix/store/nxc09gkffhsyvr5ha7jzdfdbrimg73r4-logseq-0.10.10/Applications/Logseq.app/Contents/Resources/app/node_modules/dugite/build/lib/git-process.js:82:34)
    at GitProcess.exec (/nix/store/nxc09gkffhsyvr5ha7jzdfdbrimg73r4-logseq-0.10.10/Applications/Logseq.app/Contents/Resources/app/node_modules/dugite/build/lib/git-process.js:60:21)
    at /nix/store/nxc09gkffhsyvr5ha7jzdfdbrimg73r4-logseq-0.10.10/Applications/Logseq.app/Contents/Resources/app/electron.js:14175:112
    at $G__111625$$.$G__111625__1$$ [as $cljs$core$IFn$_invoke$arity$1$] (/nix/store/nxc09gkffhsyvr5ha7jzdfdbrimg73r4-logseq-0.10.10/Applications/Logseq.app/Contents/Resources/app/electron.js:4107:175)
    at /nix/store/nxc09gkffhsyvr5ha7jzdfdbrimg73r4-logseq-0.10.10/Applications/Logseq.app/Contents/Resources/app/electron.js:13066:80 {
  code: 'ERR_INVALID_ARG_TYPE'
}
```
