From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop(aarch64-linux): 7.36.0 -> 7.46.0-1 from COPR
Date: Sun, 23 Feb 2025 19:02:26 +0000
Message-ID: <384032.c2677064189@nixpkgs.nixlore.dev>
In-Reply-To: <384032@nixpkgs.nixlore.dev>
References: <384032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384032#issuecomment-2677064189
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this locally on asahi linux based nixos with macbook air m2.

It ran fine for about a minute and then I encountered this and the program froze and closed:
```
Render process is gone

Error: Reason: crashed, Exit Code: 133
    at App.<anonymous> ([REDACTED]/app/global_errors.js:94:7)
    at App.emit (node:events:518:28)
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:87957)
    at WebContents.emit (node:events:518:28)

App Version: 7.43.0
OS: linux
```
This seems to happen pretty reliably after 30-secs to a minute of running. Looks to be something related to electron, but I haven't dug any deeper yet.
```
$ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.12-asahi, NixOS, 25.05 (Warbler), 25.05.20250221.32fb99b`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/nix/store/qc7n2v5yl42m2wq59f59ly6igiwljh11-source`
```
