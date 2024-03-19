From: "mgdigital" <mgdigital@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: homepage-dashboard customJS config is not respected
Date: Tue, 19 Mar 2024 15:39:35 +0000
Message-ID: <297168.c2007522568@nixpkgs.nixlore.dev>
In-Reply-To: <297168@nixpkgs.nixlore.dev>
References: <297168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297168#issuecomment-2007522568
X-GitHub-Login: mgdigital
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry about this! I'm afk this week due to a house move, but I'll take a look when I can!

No problem at all!

> Could you add the output of journalctl -u homepage-dashboard? And the section of your config?

Yes here's the output:

```
Mar 19 15:30:16 hetzner-nixos-1 systemd[1]: Started Homepage Dashboard.
Mar 19 15:30:17 hetzner-nixos-1 homepage[257085]: Listening on port 8082
Mar 19 15:31:09 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:31:09.967Z] error: undefined
Mar 19 15:31:16 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:31:16.244Z] error: undefined
Mar 19 15:31:25 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:31:25.744Z] error: undefined
Mar 19 15:31:28 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:31:28.444Z] error: undefined
Mar 19 15:33:15 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:33:15.893Z] error: undefined
Mar 19 15:33:16 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:33:16.237Z] warn: Failed to update prerender cache for /en [Error: EROFS: read-only file system, open '/nix/store/8kl419hdxh7dz1wi5wgq4w3bi1x1s9bg-homepage-dashboard-0.8.9/shar>
Mar 19 15:33:16 hetzner-nixos-1 homepage[257085]:   errno: -30,
Mar 19 15:33:16 hetzner-nixos-1 homepage[257085]:   code: 'EROFS',
Mar 19 15:33:16 hetzner-nixos-1 homepage[257085]:   syscall: 'open',
Mar 19 15:33:16 hetzner-nixos-1 homepage[257085]:   path: '/nix/store/8kl419hdxh7dz1wi5wgq4w3bi1x1s9bg-homepage-dashboard-0.8.9/share/homepage/.next/server/pages/en.html'
Mar 19 15:33:16 hetzner-nixos-1 homepage[257085]: }
Mar 19 15:33:16 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:33:16.608Z] error: undefined
Mar 19 15:33:16 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:33:16.671Z] error: undefined
Mar 19 15:33:16 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:33:16.759Z] error: undefined
Mar 19 15:33:19 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:33:19.044Z] error: undefined
Mar 19 15:33:19 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:33:19.082Z] error: undefined
Mar 19 15:33:19 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:33:19.097Z] error: undefined
Mar 19 15:33:19 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:33:19.184Z] error: undefined
Mar 19 15:33:20 hetzner-nixos-1 homepage[257085]: [2024-03-19T15:33:20.229Z] error: undefined
```

The above errors seem to only occur when I have custom JS so it may be related.

Here is the associated bit of config:

```
    customJS = ''
alert("customJS worked!");
'';
```

For further context, I'm trying to work around the shortcoming of homepage described here, by replacing the glances link href with the correct one: https://github.com/gethomepage/homepage/discussions/3140
