From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rtl-sdr-blog
Date: Tue, 26 Mar 2024 21:26:40 +0000
Message-ID: <279621.c2021503139@nixpkgs.nixlore.dev>
In-Reply-To: <279621@nixpkgs.nixlore.dev>
References: <279621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279621#issuecomment-2021503139
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did this to overlay the osmocom driver since gqrx for example is built against it.
 ```
nixpkgs.overlays = [
    (final: prev: {
      rtl-sdr = prev.rtl-sdr-osmocom;
    })
  ];
```

But I have not tested that it works 100 % perfectly but at least it seemed to be working and I did not find any obvious issues with oversaturation. How did you "install" the driver?

What specific modifications are you talking about that the blog driver has done exactly? This and a few later commits seem to add support for the v4 dongle in the osmocom driver [https://gitea.osmocom.org/sdr/rtl-sdr/commit/1261fbb285297da08f4620b18871b6d6d9ec2a7b](https://gitea.osmocom.org/sdr/rtl-sdr/commit/1261fbb285297da08f4620b18871b6d6d9ec2a7b)
