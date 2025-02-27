From: "victorb" <victorb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: silverbullet crashes after restarting the service
Date: Thu, 27 Feb 2025 17:25:58 +0000
Message-ID: <354003.c2688629764@nixpkgs.nixlore.dev>
In-Reply-To: <354003@nixpkgs.nixlore.dev>
References: <354003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354003#issuecomment-2688629764
X-GitHub-Login: victorb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (or something similar) seems to be happening again, after restarting the silverbullet service, it crashes:
```
Feb 27 18:17:25 processor systemd[1]: Starting Silverbullet service...
Feb 27 18:17:25 processor systemd[1]: Started Silverbullet service.
Feb 27 18:17:26 processor silverbullet[53586]: Using KV as a database backend (/storage/docs/main/.silverbullet.db).
Feb 27 18:17:26 processor silverbullet[53586]: Going to start SilverBullet binding to 10.0.0.79:4693
Feb 27 18:17:26 processor silverbullet[53586]: Using local disk as a storage backend: /storage/docs/main
Feb 27 18:17:26 processor silverbullet[53586]: Unhandled rejection: PromiseRejectionEvent {
Feb 27 18:17:26 processor silverbullet[53586]:   bubbles: false,
Feb 27 18:17:26 processor silverbullet[53586]:   cancelable: true,
Feb 27 18:17:26 processor silverbullet[53586]:   composed: false,
Feb 27 18:17:26 processor silverbullet[53586]:   currentTarget: Window {},
Feb 27 18:17:26 processor silverbullet[53586]:   defaultPrevented: false,
Feb 27 18:17:26 processor silverbullet[53586]:   eventPhase: 2,
Feb 27 18:17:26 processor silverbullet[53586]:   srcElement: null,
Feb 27 18:17:26 processor silverbullet[53586]:   target: Window {},
Feb 27 18:17:26 processor silverbullet[53586]:   returnValue: true,
Feb 27 18:17:26 processor silverbullet[53586]:   timeStamp: 0,
Feb 27 18:17:26 processor silverbullet[53586]:   type: "unhandledrejection",
Feb 27 18:17:26 processor silverbullet[53586]:   promise: Promise {
Feb 27 18:17:26 processor silverbullet[53586]:     <rejected> ReferenceError: window is not defined
Feb 27 18:17:26 processor silverbullet[53586]:     at IV.hashSHA256 (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:87:33860)
Feb 27 18:17:26 processor silverbullet[53586]:     at IV.init (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:87:33272)
Feb 27 18:17:26 processor silverbullet[53586]:     at eventLoopTick (ext:core/01_core.js:175:7)
Feb 27 18:17:26 processor silverbullet[53586]:     at async zX.init (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:2384:18073)
Feb 27 18:17:26 processor silverbullet[53586]:     at async rX.start (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:2385:7437)
Feb 27 18:17:26 processor silverbullet[53586]:     at async F.gj [as actionHandler] (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:2385:13469244)
Feb 27 18:17:26 processor silverbullet[53586]:     at async F.execute (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:24:8601)
Feb 27 18:17:26 processor silverbullet[53586]:     at async F.parseCommand (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:24:6314)
Feb 27 18:17:26 processor silverbullet[53586]:     at async file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:2418:6541
Feb 27 18:17:26 processor silverbullet[53586]:   },
Feb 27 18:17:26 processor silverbullet[53586]:   reason: ReferenceError: window is not defined
Feb 27 18:17:26 processor silverbullet[53586]:     at IV.hashSHA256 (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:87:33860)
Feb 27 18:17:26 processor silverbullet[53586]:     at IV.init (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:87:33272)
Feb 27 18:17:26 processor silverbullet[53586]:     at eventLoopTick (ext:core/01_core.js:175:7)
Feb 27 18:17:26 processor silverbullet[53586]:     at async zX.init (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:2384:18073)
Feb 27 18:17:26 processor silverbullet[53586]:     at async rX.start (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:2385:7437)
Feb 27 18:17:26 processor silverbullet[53586]:     at async F.gj [as actionHandler] (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:2385:13469244)
Feb 27 18:17:26 processor silverbullet[53586]:     at async F.execute (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:24:8601)
Feb 27 18:17:26 processor silverbullet[53586]:     at async F.parseCommand (file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:24:6314)
Feb 27 18:17:26 processor silverbullet[53586]:     at async file:///nix/store/i26s6ip3qjzb80bdwnijzjnz0mmkhzqy-silverbullet-0.9.4/lib/silverbullet.js:2418:6541
Feb 27 18:17:26 processor silverbullet[53586]: }
```Seemingly, `deno_1` has been dropped in `nixos-24.11` as the fix highlighted by @gepbird no longer can be applied.
```
building Nix...
building the system configuration...
error:
       … while calling the 'head' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35741:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:33591:
       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.silverbullet.serviceConfig':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/web-apps/silverbullet.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'deno_1' missing
       at /etc/nixos/modules/silverbullet.nix:17:14:
           16|     package = pkgs.silverbullet.override {
           17|       deno = pkgs.deno_1;
             |              ^
           18|     };
       Did you mean one of deno or dune_1?
make: *** [Makefile:75: server-rebuild-nixos] Error 1

```
AFAIK, Deno2 migration happened at version `0.10.1` of Silverbullet (latest was `0.10.4`), nixos `24.11` is currently packaging `0.9.4` it seems. https://github.com/NixOS/nixpkgs/blob/5d7db4668d7a0c6cc5fc8cf6ef33b008b2b1ed8b/pkgs/by-name/si/silverbullet/package.nix#L9-L15

> I noticed this issue when trying to set up silverbullet on our raspberry pi 4. Another thing is this issue doesn't happen without setting SB_USER and SB_AUTH_TOKEN environment variables.

I'm seeing the same thing. If I pass in `SB_USER`, I see the crash above. If I remove `SB_USER`, everything seems to work.
