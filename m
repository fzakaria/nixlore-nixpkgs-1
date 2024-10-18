From: "ryuheechul" <ryuheechul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working on latest nixos-unstable commit
Date: Fri, 18 Oct 2024 01:10:39 +0000
Message-ID: <346443.c2421022288@nixpkgs.nixlore.dev>
In-Reply-To: <346443@nixpkgs.nixlore.dev>
References: <346443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346443#issuecomment-2421022288
X-GitHub-Login: ryuheechul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bluetooth audio quality got affected after I upgraded nixos to the recent one (13th Oct), https://github.com/NixOS/nixpkgs/commit/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c from this older one (14th Aug), https://github.com/NixOS/nixpkgs/commit/c3aa7b8938b17aebd2deecf7be0636000d62a2b9.

In my case, Bluetooth pairing to my headset itself worked fine but the audio play stuttered and the audio does not sync with video and skips some frames and resyncs briefly and keep repeating the unsync and the resync forever.

I tried to identify which package is exactly affected (looked into the upgrdaed `pipewire`, `wireplumber`, `bluez`), however instead of being able to tell which of version of which package is affected, weirdly fixing a drift in the system time was the solution since every time I fix the system time the problem immediately disappeared.

I don't possess enough knowledge to understand why the system time was the cause and the solution but that's what I experienced and tested in my case non the less.
