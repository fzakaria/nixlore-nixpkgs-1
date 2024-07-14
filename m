From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Second monitor stops working after nvidia update
Date: Sun, 14 Jul 2024 18:21:28 +0000
Message-ID: <324252.c2227441193@nixpkgs.nixlore.dev>
In-Reply-To: <324252@nixpkgs.nixlore.dev>
References: <324252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324252#issuecomment-2227441193
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That drm output is kind of suspect:
- `card0` appears to be simplefb, are you using modesetting on the nvidia driver?
- `card1` *looks* like an nvidia card, but it doesn't have a DVI output?
- `card2` seems to be a subdevice, so possibly an iGPU? But it doesn't have any outputs at all.

Could you perhaps check what the drm subsystem looked like when your system was working properly? Just to figure out if it is even involved at all.
