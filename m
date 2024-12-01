From: "cician" <cician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working on latest nixos-unstable commit
Date: Sun, 01 Dec 2024 15:59:53 +0000
Message-ID: <346443.c2509873213@nixpkgs.nixlore.dev>
In-Reply-To: <346443@nixpkgs.nixlore.dev>
References: <346443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346443#issuecomment-2509873213
X-GitHub-Login: cician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just upgraded from NixOS 24.05 to 24.11 and BT headphones stopped working for me too. It connects, I can hear sound for a few seconds then it stops and I can't reconnect unless I redo pairing. KDE/pipewire shows them as still connected, but the system log shows errors like this:

```
[  173.299699] input: OPENEAR Duet (AVRCP) as /devices/virtual/input/input25
[  178.523961] Bluetooth: hci0: ACL packet for unknown connection handle 3837
[  332.252774] input: OPENEAR Duet (AVRCP) as /devices/virtual/input/input26
[  337.687566] Bluetooth: hci0: ACL packet for unknown connection handle 3837
[  464.692552] input: OPENEAR Duet (AVRCP) as /devices/virtual/input/input27
[  469.713167] Bluetooth: hci0: ACL packet for unknown connection handle 3837
[  496.066954] Bluetooth: hci0: ACL packet for unknown connection handle 3837
[  514.904226] Bluetooth: hci0: link tx timeout
[  514.904235] Bluetooth: hci0: killing stalled connection 41:42:ff:e3:39:0a
[  544.290349] input: OPENEAR Duet (AVRCP) as /devices/virtual/input/input28
[  549.277843] Bluetooth: hci0: ACL packet for unknown connection handle 3837
[ 1122.569662] input: OPENEAR Duet (AVRCP) as /devices/virtual/input/input29
[ 1127.511346] Bluetooth: hci0: ACL packet for unknown connection handle 3837
[ 1185.083655] Bluetooth: hci0: corrupted SCO packet
[ 1837.749682] perf: interrupt took too long (2512 > 2500), lowering kernel.perf_event_max_sample_rate to 79000
[ 2064.931431] sched: RT throttling activated
[ 2571.966485] perf: interrupt took too long (3155 > 3140), lowering kernel.perf_event_max_sample_rate to 63000
[ 3099.322908] input: OPENEAR Duet (AVRCP) as /devices/virtual/input/input30
[ 3104.563181] Bluetooth: hci0: ACL packet for unknown connection handle 3837

```

The discovery and pairing doesn't seem to be affected in my case.

This is on Linux kernel 6.11.10 and bluez-5.78. On the old system I was already on 6.11.10. I'm on a NixOS flake so I can still boot into the older derivation and confirm that it works well there.
I'm not running LTS kernel only because some of my hardware is not yet supperted there.

I noted two things:

1. When I manage to make it work, the quality sucks compared to before. Making me thing the used codecs changed. So I checked and in fact not all BT modes/codecs are available. I only have "Headset Unit mSBC" on NixOS 24.11, but on NixOS 24.05 I used "High Fidelity Playback" with AAC or SBC codec.

2. If sound is already playing when connecting as long as it continues (just playing a song) then the connection stays on. I can disconnect and reconnect without unpairing and pairing again. Just pausing the song causes it to disconnect within a few seconds. KDE/Pipewire shows it as still connected, but I see it in logs or with bluetoothctl open.

I have MEDIATEK MT7921 802.11ax PCI Express Wireless Network Adapter.
