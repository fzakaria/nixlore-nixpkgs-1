From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: make `/tmp`
Date: Sun, 07 Apr 2024 14:14:25 +0000
Message-ID: <301755.r1985105666@nixpkgs.nixlore.dev>
In-Reply-To: <301755@nixpkgs.nixlore.dev>
References: <301755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301755#pullrequestreview-1985105666
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This changes all images to have a `/tmp`, even ones that don't need them.
Each unnecessary "capability" reduces the security of an image, and for a number of images, this will be the first writable directory.

Furthermore if we were to go down this path, `streamLayeredImage` would have to grow an unbounded number of features, eventually encompassing a large part of core NixOS. This would entail a loss of efficiency and flexibility, because the lower level primitive operation would be gone.

I'd prefer a solution where we either reuse modules of NixOS (for a really high-level and standardized interface), or something like `shadowSetup` where it's the caller's responsibility to pass it in.
