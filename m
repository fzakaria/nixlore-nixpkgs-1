From: "RedEtherbloom" <RedEtherbloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Wed, 26 Mar 2025 13:39:43 +0000
Message-ID: <359680.c2754437517@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2754437517
X-GitHub-Login: RedEtherbloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey!
> 
> Honestly I’m quite confused right now. What problem exactly is going on?
> 
> The original problem for this issue (alvr crashing if you used the mandatory vrmonitor launch args) has been miraculously fixed somehow sometime between December and March.
> 
> ALVR 20.12.1 is working fine for me on latest nixos-unstable (with software encoding).
> 
> I’m the new ALVR maintainer on nixpkgs now and I will probably take a look into the nvenc/hardware encoding on nvidia thing soon (note that this doesn’t break alvr entirely, you just need to use software encoding), but that doesn’t seem to be what you’re talking about since the problem originally reported on this issue wasn’t related to nvidia.

Sorry, I may have confused issues, keeping track of all the alvr related nix issues has been a lot. 
I had the crash issue as well, but software encoding fixed it, although the performance isn't the best.
The tail of this issue had some other people with Nvidia problems, I thought they may be related so I added some of the details that I found over my debugging attempts over the last week.
Combine that with being still slightly ill and tired and my brain jumped over some steps.

> > ALVR supposedly also switched recently from flatpak to statically compiled, so this could explain the nix breakage.
> 
> Uhhh we’re compiling ALVR from source so I don’t see why that’d make a difference. Could you elaborate on what’s breaking for you, please? This seems like a new issue.

The NvEnc issues. 
The switch from flatpak to statically compiled has been an answer I got from their Discord server of why NvEnc may break, as they're custom compiling their ffmpeg with some patches etc. and used to ship a flatpak with this ffmpeg and specific nvenc header version pre-packaged.
(I haven't used ALVR for long so I wasn't sure if Nix used to ship an AppImage or Flatpak of it as well, so that's why I tried to relay this information).

I'll go back to resting now, hope this cleared up the confusion. Words are a bit hard at the moment.
