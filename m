From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vid-stab: unstable-2022-05-30 -> 1.1.1-unstable-2024-06-15, and other enhancements
Date: Sun, 08 Sep 2024 04:01:13 +0000
Message-ID: <340433.c2336535952@nixpkgs.nixlore.dev>
In-Reply-To: <340433@nixpkgs.nixlore.dev>
References: <340433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340433#issuecomment-2336535952
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using

    ffmpeg -f lavfi -i testsrc=duration=10:size=1280x720:rate=30 -vf vidstabtransform,unsharp=5:5:0.8:3:3:0.4 /tmp/out_stabilized.mp4

I get

```
...
[Parsed_vidstabtransform_0 @ 0x1ff15c0] Video transformation/stabilization settings (pass 2/2):
[Parsed_vidstabtransform_0 @ 0x1ff15c0]     input     = transforms.trf
[Parsed_vidstabtransform_0 @ 0x1ff15c0]     smoothing = 15
[Parsed_vidstabtransform_0 @ 0x1ff15c0]     optalgo   = gauss
[Parsed_vidstabtransform_0 @ 0x1ff15c0]     maxshift  = -1
[Parsed_vidstabtransform_0 @ 0x1ff15c0]     maxangle  = -1.000000
[Parsed_vidstabtransform_0 @ 0x1ff15c0]     crop      = Keep
[Parsed_vidstabtransform_0 @ 0x1ff15c0]     relative  = True
[Parsed_vidstabtransform_0 @ 0x1ff15c0]     invert    = False
[Parsed_vidstabtransform_0 @ 0x1ff15c0]     zoom      = 0.000000
[Parsed_vidstabtransform_0 @ 0x1ff15c0]     optzoom   = Static (1)
[Parsed_vidstabtransform_0 @ 0x1ff15c0]     interpol  = Bi-Linear (2)
[vidstabtransform @ 0x7ffe82bc6df8] Final zoom: 0.000000
Segmentation fault (core dumped)

```

On x86_64-linux. On master/unstable however, I get:

```

[Parsed_vidstabtransform_0 @ 0x21aa5c0] Video transformation/stabilization settings (pass 2/2):
[Parsed_vidstabtransform_0 @ 0x21aa5c0]     input     = transforms.trf
[Parsed_vidstabtransform_0 @ 0x21aa5c0]     smoothing = 15
[Parsed_vidstabtransform_0 @ 0x21aa5c0]     optalgo   = gauss
[Parsed_vidstabtransform_0 @ 0x21aa5c0]     maxshift  = -1
[Parsed_vidstabtransform_0 @ 0x21aa5c0]     maxangle  = -1.000000
[Parsed_vidstabtransform_0 @ 0x21aa5c0]     crop      = Keep
[Parsed_vidstabtransform_0 @ 0x21aa5c0]     relative  = True
[Parsed_vidstabtransform_0 @ 0x21aa5c0]     invert    = False
[Parsed_vidstabtransform_0 @ 0x21aa5c0]     zoom      = 0.000000
[Parsed_vidstabtransform_0 @ 0x21aa5c0]     optzoom   = Static (1)
[Parsed_vidstabtransform_0 @ 0x21aa5c0]     interpol  = Bi-Linear (2)
[Parsed_vidstabtransform_0 @ 0x21aa5c0] cannot open input file transforms.trf
[Parsed_vidstabtransform_0 @ 0x21aa5c0] Failed to configure input pad on Parsed_vidstabtransform_0
[vf#0:0 @ 0x217c900] Error reinitializing filters!
Failed to inject frame into filter network: No such file or directory
Error while filtering: No such file or directory
[out#0/mp4 @ 0x21a8040] Nothing was written into output file, because at least one of its streams received no packets.
```
