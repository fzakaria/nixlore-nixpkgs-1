From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zed-editor: 0.165.4 -> 0.166.1
Date: Fri, 20 Dec 2024 10:25:38 +0000
Message-ID: <356757.c2556710519@nixpkgs.nixlore.dev>
In-Reply-To: <356757@nixpkgs.nixlore.dev>
References: <356757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356757#issuecomment-2556710519
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-linux`
> ❌ 2 packages failed to build:
> 
>     * livekit-libwebrtc
> 
>     * zed-editor

Oh interesting, I'll try to figure out what's going wrong there.

Edit: `aarch64-linux-gnu-gcc: not found` sounds like WebRTC is expecting some kind of cross compiler when targeting aarch64 instead of just using `gcc`

Edit 2:  Fortunately that appears to be a problem that was solved in the Chromium package already, where they have this patch: https://github.com/NixOS/nixpkgs/blob/d3c42f187194c26d9f0309a8ecc469d6c878ce33/pkgs/applications/networking/browsers/chromium/common.nix#L638-L642
