From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Wed, 22 May 2024 00:07:23 +0000
Message-ID: <306457.c2123618931@nixpkgs.nixlore.dev>
In-Reply-To: <306457@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#issuecomment-2123618931
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm slightly worried about unconditionally handing out capabilities, that are not strictly required. My deployment currently only binds to a UNIX socket, and I honestly don't want it to be able bind to privileged ports by default.

```
# ss -lpn | grep forgejo
u_str LISTEN 0      128                     /run/forgejo/forgejo.sock 22892                  * 0    users:((".gitea-wrapped",pid=1603,fd=11))    
```
