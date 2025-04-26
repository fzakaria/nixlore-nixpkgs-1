From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: fix cross build
Date: Sat, 26 Apr 2025 16:31:23 +0000
Message-ID: <401554.c2832418450@nixpkgs.nixlore.dev>
In-Reply-To: <401554@nixpkgs.nixlore.dev>
References: <401554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401554#issuecomment-2832418450
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed running into this. It seems mangohud is trying to open a file in the `/sys` path that doesn't exist (`/sys/bus/pci/devices/0000:00:02.0/drm/card2/gt/gt0/throttle_reason_status`). This happens on master and on this PR, cross or not, only when running against my nvidia gpu with nouveau drivers.

The failure is consistently the same, though it is 100% consistent on cross and flaky on native.

Judging by https://github.com/flightlessmango/MangoHud/blob/dc309505247e0cc18218c15e32f034131f96fe12/src/nvidia.cpp#L130-L138 it seems to be calling a function from `hwloc`, which is surprising - hwloc is not part of mangohud at all! I'll see what happens if i add it to `buildInputs`, but i don't have much hope.
