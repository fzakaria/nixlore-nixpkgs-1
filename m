From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Tue, 14 Nov 2023 23:50:01 +0000
Message-ID: <266355.c1811574414@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1811574414
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the wsjtx_rigctl debug from my test
[WSJT-X_RigControl.log](https://github.com/NixOS/nixpkgs/files/13358356/WSJT-X_RigControl.log)


Actions taken:
- Launched wsjtx built with hamlib from latest commit referenced above.
- Re-selected 2m to ensure correct setting sent to cat control / rig (flrig - ft-818)
- FL Rig showed expected settings (144.174 / 144.175 / DIG)
- Waited for new cycle to enable TX in off cycle (TX started at ~2s/15s)
- Allowed TX to complete one additional round (TX started at ~2s/15s)
- Halted TX
- Closed WSJTX

Here's some screenshots with the timing in above steps.

Reselecting 2m before starting any TX.
![Screenshot_20231114_184050](https://github.com/NixOS/nixpkgs/assets/11077277/6465db2e-8b4b-4e40-974a-fa12a25660ea)

First TX Cycle
![Screenshot_20231114_184122](https://github.com/NixOS/nixpkgs/assets/11077277/3f65d0cf-6ecc-4182-8ff4-c1357c3790fc)

Second TX Cycle
![Screenshot_20231114_184145](https://github.com/NixOS/nixpkgs/assets/11077277/d1a80636-487e-4989-b531-6c876f903670)


I also just tried a few more attempts to try and track down the issue with the split switching/setting frequency and it's inconsistent behavior. So I'm not sure exactly what's happening, sometimes it's on the right VFO but wrong frequency, sometimes it's on the wrong VFO and right frequency, sometimes both wrong... Very strange.
