From: "xdevs23" <xdevs23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networking between docker containers fails unless ~~firewall~~ checkReversePath is disabled
Date: Mon, 03 Mar 2025 22:49:34 +0000
Message-ID: <298165.c2695744319@nixpkgs.nixlore.dev>
In-Reply-To: <298165@nixpkgs.nixlore.dev>
References: <298165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298165#issuecomment-2695744319
X-GitHub-Login: xdevs23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My situation is that I have a container with a defined network, gateway being 172.39.16.1. I'm running something on the host and the container (172.39.16.2) is meant to connect to the host. However, the connection does not go through and I can see following message in dmesg:

```
refused connection: IN=br-46d3f1240d36 OUT= PHYSIN=vethb863415 MAC=02:42:0b:2a:71:17:02:42:ac:27:10:02:08:00 SRC=172.39.16.2 DST=172.39.16.1 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=48678 DF PROTO=TCP SPT=33762 DPT=7638 WINDOW=64240 RES=0x00 SYN URGP=0
```

It does work when I curl the port on the host, but not inside the container.

I tried `checkReversePath` but that did not help.
