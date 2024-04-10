From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Wed, 10 Apr 2024 12:25:06 +0000
Message-ID: <279789.c2047407090@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2047407090
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI: after today's nixos-unstable update (bump from last week) my Asus PG278Q became completely invisible to the system

Actually I had to run this manually after system booted (those 2 hotplugs might be redundant, but I'm not sure):
```
echo on >/sys/kernel/debug/dri/1/DP-1/force
echo 1 >/sys/kernel/debug/dri/1/DP-1/trigger_hotplug
cat /run/current-system/firmware/edid/PG278Q_120.bin >/sys/kernel/debug/dri/1/DP-1/edid_override
echo 1 >/sys/kernel/debug/dri/1/DP-1/trigger_hotplug
```

so the kernel stopped handling `video=DP-1:e`
