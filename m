From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sun, 24 Nov 2024 10:19:34 +0000
Message-ID: <354535.c2495921556@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2495921556
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah ok, misunderstood. So it's this removed line that broke it?
> 
> ```
> mkdir -p -m 0700 $out
> ```

I think so.

It's a good change, as most people would `rm $out` when using `runInLinuxVM`, but we must address the backward incompatibility.
