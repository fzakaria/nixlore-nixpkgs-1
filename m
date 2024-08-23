From: "rsareth" <rsareth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS SSM agent can not get instance credentials when any docker container is running
Date: Fri, 23 Aug 2024 06:29:24 +0000
Message-ID: <330622.c2306383580@nixpkgs.nixlore.dev>
In-Reply-To: <330622@nixpkgs.nixlore.dev>
References: <330622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330622#issuecomment-2306383580
X-GitHub-Login: rsareth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this https://forums.docker.com/t/how-to-prevent-docker-from-creating-virtual-interface-on-wrong-private-network/124552/6 and it seems that is at OS level on the networking configuration.

The workaround is in there: https://github.com/NixOS/nixpkgs/issues/109389#issue-786213418
I just added this as mentionned in the issue:
```nix
{
  networking.dhcpcd.denyInterfaces = [ "veth*" ];
}
```
