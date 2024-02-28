From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gns3-server: fix ubridge_path
Date: Wed, 28 Feb 2024 17:11:53 +0000
Message-ID: <292095.c1969460357@nixpkgs.nixlore.dev>
In-Reply-To: <292095@nixpkgs.nixlore.dev>
References: <292095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292095#issuecomment-1969460357
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I get:
```
Could not determine uBridge version for /run/wrappers/bin/ubridge
```

I guess it has something to do with permissions. But since there is no logging in the gns3server for this part, I would probably need to patch the gns3-server package to get that message.

I have tried adding `o=rx` to security wrapper, but that didn't fix the problem. And since it runs fine when launched as normal user with docker and ubridge groups, I suspect it has something to do with systemd service config.
