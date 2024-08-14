From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: Failed to update prerender cache
Date: Wed, 14 Aug 2024 15:52:27 +0000
Message-ID: <328621.c2289169152@nixpkgs.nixlore.dev>
In-Reply-To: <328621@nixpkgs.nixlore.dev>
References: <328621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328621#issuecomment-2289169152
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is just the `environmentFile` option being used slightly wrong.

I don't use that option, yet I still run into the same error message.

```nix
  services.homepage-dashboard = {
    enable = true;
    settings = {
      title = "Testing Dashboard";
    };
    services = [
      {
        "Monitoring" = [
          {
            "Smokeping" = {
              href = "https://snip";
              description = "Blackbox Monitoring";
            };
          }
        ];
      }
      {
        "Other" = [
          {
            "Thing" = {
              href = "https://snip";
              description = "Thing";
            };
          }
        ];
      }
    ];
  };

```

```
Aug 14 15:48:01 snip homepage[4602]: [2024-08-14T15:48:01.041Z] warn: Failed to update prerender cache for /en Error: EROFS: read-only file system, open '/nix/store/rjbpamjlgkla544dfhfllvr80ydbj4b5-homepage-dashboard-0.8.13/share/homepage/.next/server/pages/en.html'
Aug 14 15:48:01 snip homepage[4602]:     at async open (node:internal/fs/promises:639:25)
Aug 14 15:48:01 snip homepage[4602]:     at async Object.writeFile (node:internal/fs/promises:1219:14)
Aug 14 15:48:01 snip homepage[4602]:     at async FileSystemCache.set (/nix/store/rjbpamjlgkla544dfhfllvr80ydbj4b5-homepage-dashboard-0.8.13/share/homepage/node_modules/next/dist/server/lib/incremental-cache/file-system-cache.js:69:13)
Aug 14 15:48:01 snip homepage[4602]:     at async IncrementalCache.set (/nix/store/rjbpamjlgkla544dfhfllvr80ydbj4b5-homepage-dashboard-0.8.13/share/homepage/node_modules/next/dist/server/lib/incremental-cache/index.js:113:13)
Aug 14 15:48:01 snip homepage[4602]:     at async /nix/store/rjbpamjlgkla544dfhfllvr80ydbj4b5-homepage-dashboard-0.8.13/share/homepage/node_modules/next/dist/server/response-cache/index.js:98:25 {
Aug 14 15:48:01 snip homepage[4602]:   errno: -30,
Aug 14 15:48:01 snip homepage[4602]:   code: 'EROFS',
Aug 14 15:48:01 snip homepage[4602]:   syscall: 'open',
Aug 14 15:48:01 snip homepage[4602]:   path: '/nix/store/rjbpamjlgkla544dfhfllvr80ydbj4b5-homepage-dashboard-0.8.13/share/homepage/.next/server/pages/en.html'
Aug 14 15:48:01 snip homepage[4602]: }
```
