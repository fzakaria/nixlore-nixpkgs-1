From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-discord-ipc-bridge: add support for darwin hosts
Date: Sat, 13 Dec 2025 12:24:40 +0000
Message-ID: <393891.c3649335926@nixpkgs.nixlore.dev>
In-Reply-To: <393891@nixpkgs.nixlore.dev>
References: <393891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393891#issuecomment-3649335926
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. I tried putting a sanity check in `passthru.tests` that runs on x86_64-linux and x86_64-darwin (and calls `pkgsCross.mingwW64.wine-discord-ipc-bridge`), but attempting to build `wine-discord-ipc-bridge.tests` for e.g. x86_64-linux will try to build the package for Linux instead of Windows.

Would you suggest making a wrapper derivation like DXVK? This would also make it clearer that although the exe needs to target x86(_64)-windows, the host platform has to either be x86_64-linux or x86_64-darwin.
