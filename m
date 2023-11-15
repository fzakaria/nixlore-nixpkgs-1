From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Wed, 15 Nov 2023 23:32:45 +0000
Message-ID: <266355.c1813457683@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1813457683
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set the rig in wsjtx from **yesterday's build** to ft818 instead of flrig works okay but still has some odd behavior when setting the offset frequency, looks like it cycles twice before setting the correct frequency offset. Doesn't seem to be changing vfo, just swapping the frequency but much harder to tell without FLRIG.

I rebuilt hamlib to the latest commit, then rebuilt wsjtx using the latest lib, failed to open wsjtx at first but then got in and switched to FLRIG. That also seems to work okay now less delay than before which is acceptable and similar to that when I set the rig directly in wsjtx. TX frequency also seems to be getting set correctly as well. However now it's not split, VFO doesn't change, just the frequency changing on VFO_A. 

Here's the wsjtx debug from FLRIG
[FLRIG-WSJT-X_RigControl.log](https://github.com/NixOS/nixpkgs/files/13370704/FLRIG-WSJT-X_RigControl.log)


Then tried to revert to setting the rig in WSJTX to FT818 when built from the latest hamlib commits and I now get seg faults. FLRIG works, Direct Rig doesn't. Not sure what's happening there.
