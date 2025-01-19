From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cloudflared` service goes down until manually restarted after an outage
Date: Sun, 19 Jan 2025 08:25:16 +0000
Message-ID: <365275.c2600755366@nixpkgs.nixlore.dev>
In-Reply-To: <365275@nixpkgs.nixlore.dev>
References: <365275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365275#issuecomment-2600755366
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could help I think: 

```nix
systemd.services."cloudflared-tunnel-${name}".serviceConfig.RestartSec = "5";
```
