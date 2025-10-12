From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Sun, 12 Oct 2025 13:58:47 +0000
Message-ID: <341129.r3328402414@nixpkgs.nixlore.dev>
In-Reply-To: <341129@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#pullrequestreview-3328402414
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deployed this to my test system, as:
```
virtualisation.xen.guest.enable = true;
virtualisation.xen.guest.type = "pv";
```
But the system ended up not booting since it's using PvGrub to boot. Then I tried omitting `virtualisation.xen.guest.type` as `null` to get the Guest Agent service alone, it starts and then gives me this:
```
[root@nixos:~]# journalctl -u xen-guest-agent.service
Oct 12 10:25:06 nixos systemd[1]: Started Xen guest agent.
Oct 12 10:25:06 nixos xen-guest-agent[532]: Loading libxenstore.so.3.0
Oct 12 10:25:07 nixos xen-guest-agent[532]: Failed to load libxenstore.so.3.0
Oct 12 10:25:07 nixos xen-guest-agent[532]: Loading libxenstore.so.4
Oct 12 10:25:07 nixos xen-guest-agent[532]: cannot write control/feature-balloon (impacts XAPI's squeezed)
```

Adding `xen_balloon` manually leads to the same result. Did I miss something?
