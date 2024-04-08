From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: exclude patch of removed tests
Date: Mon, 08 Apr 2024 15:22:52 +0000
Message-ID: <302544.c2043044566@nixpkgs.nixlore.dev>
In-Reply-To: <302544@nixpkgs.nixlore.dev>
References: <302544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302544#issuecomment-2043044566
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, `patches/chromium/m122_webcodecs_disable_async_videoframe_readback_to_mitigate_a.patch` (fixing CVE-2024-2886) was backported in commit https://github.com/electron/electron/commit/c29526b721ae37983efb9968dccc53d23b081d05 and it also modified `content/test/data/gpu/webcodecs/copyTo.html` which is removed earlier in our build. (Because it's too big for the hydra Nix store? I guess there's probably a lot of image and video test cases taking up way more space than just source code)
