From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: anyconnect
Date: Thu, 03 Sep 2026 22:34:12 +0000
Message-ID: <306647.c5533007519@nixpkgs.nixlore.dev>
In-Reply-To: <306647@nixpkgs.nixlore.dev>
References: <306647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306647#issuecomment-5533007519
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a possibly similar problem with openconnect.  For me, Network-manager would show the username/password for login fine, and then would show the 2 factor prompt.  However, there would be nowhere to enter the 2 factor code.

I finally got it working by entering it from the cli:
```nmcli connection show
# note the UUID of the connection you want

nmcli --ask connection up <UUID from above>
```
It then shows a lock icon in the network manager panel and check mark next to the connection under `VPN Connections`.
