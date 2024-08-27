From: "joegilkes" <joegilkes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: Failed to update prerender cache
Date: Tue, 27 Aug 2024 22:29:43 +0000
Message-ID: <328621.c2313685377@nixpkgs.nixlore.dev>
In-Reply-To: <328621@nixpkgs.nixlore.dev>
References: <328621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328621#issuecomment-2313685377
X-GitHub-Login: joegilkes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm also having this problem. I've been trying to set this up for the first time today with widgets for Jellyfin, AdGuard and Glance (config [here](https://github.com/joegilkes/nixos-config/blob/2c269797da617be1efed0fa6d4305066ed6a2634/systems/x86_64-linux/giants-deep/homepage.nix), running everything on `unstable` so should be on the latest version), but when I re-`nixos-rebuild switch` and restart the `homepage-dashboard` service, I get this:

```
Aug 27 23:25:24 giants-deep systemd[1]: Started Homepage Dashboard.
Aug 27 23:25:24 giants-deep homepage[31457]: Listening on port 8082
Aug 27 23:25:29 giants-deep homepage[31457]: [2024-08-27T22:25:29.769Z] warn: Failed to update prerender cache for /en Error: EROFS: read-only file system, open '/nix/store/2p733ck0n0byi6f5s4qwc0phd2mf7w26-homepage-dashboard-0.9.6/share/homepage/.next/server/pages/en.html'
Aug 27 23:25:29 giants-deep homepage[31457]:     at async open (node:internal/fs/promises:639:25)
Aug 27 23:25:29 giants-deep homepage[31457]:     at async Object.writeFile (node:internal/fs/promises:1219:14)
Aug 27 23:25:29 giants-deep homepage[31457]:     at async FileSystemCache.set (/nix/store/2p733ck0n0byi6f5s4qwc0phd2mf7w26-homepage-dashboard-0.9.6/share/homepage/node_modules/next/dist/server/lib/incremental-cache/file-system-cache.js:69:13)
Aug 27 23:25:29 giants-deep homepage[31457]:     at async IncrementalCache.set (/nix/store/2p733ck0n0byi6f5s4qwc0phd2mf7w26-homepage-dashboard-0.9.6/share/homepage/node_modules/next/dist/server/lib/incremental-cache/index.js:113:13)
Aug 27 23:25:29 giants-deep homepage[31457]:     at async /nix/store/2p733ck0n0byi6f5s4qwc0phd2mf7w26-homepage-dashboard-0.9.6/share/homepage/node_modules/next/dist/server/response-cache/index.js:98:25 {
Aug 27 23:25:29 giants-deep homepage[31457]:   errno: -30,
Aug 27 23:25:29 giants-deep homepage[31457]:   code: 'EROFS',
Aug 27 23:25:29 giants-deep homepage[31457]:   syscall: 'open',
Aug 27 23:25:29 giants-deep homepage[31457]:   path: '/nix/store/2p733ck0n0byi6f5s4qwc0phd2mf7w26-homepage-dashboard-0.9.6/share/homepage/.next/server/pages/en.html'
Aug 27 23:25:29 giants-deep homepage[31457]: }
```

This is the only error I see, and it gets printed again when I refresh the page with the button in the bottom right. Weirdly I don't see any errors on the web page, but the AdGuard module and all of the Glance modules fail to show up at all. Not sure if that's similar to what @vifino was seeing when they said

> I cannot update my config once the initial deployment happened. Restarting does nothing.

since it could be the page not updating properly from the state it was initially created in. For reference, I've attached a screenshot of the page that the linked config is currently generating.

![image](https://github.com/user-attachments/assets/6981ec0c-8da7-47a9-9be2-af4b40394d74)
