From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pigg
Date: Wed, 01 Jan 2025 13:11:31 +0000
Message-ID: <332740.c2567004450@nixpkgs.nixlore.dev>
In-Reply-To: <332740@nixpkgs.nixlore.dev>
References: <332740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332740#issuecomment-2567004450
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it’s not a lockfile; the locking is done by process name. This file just stores info about how to connect to the currently running instance.

I tried patching it to /tmp/piglet.info, but it leaves the file for the next instance to clean up, so the sticky bit caused an issue when switching users.

Example contents of piglet.info (addresses have been replaced):
```
nodeid : ugjuvg45wmis6ev1iup15i9p0g1tpnxckq5s7yprylrfucuxriqaj
local addresses : 203.0.113.98:37461 [2001:db8:4200:f92:cc4e:518:4f3b:729c]:37462 192.0.2.10:37461 [2001:db8:f92:4200::746]:37462 [2001:db8:4200:f92:7c94:dcc6:62d9:8a67]:37462
relay_url : https://use1-1.relay.iroh.network./
```
