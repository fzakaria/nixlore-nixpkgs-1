From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 22 Sep 2024 18:52:42 +0000
Message-ID: <308097.c2366915925@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2366915925
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’ll run an update to see if I get that CUDA 12.6 (and the newest kernel) and see if it continues working or if it gets the same problems as you’re having

Update finished. Alvr still works flawlessly here, now on the latest commit (that reverted the broken changes).  
(Tho I’m pretty sure cuda 12.6 doesn’t exist, I’m still on 12.4 I think lmao?)


> > Yes, I do have cudaSupport enabled. I’m on NVidia 560.35.03, apparently on CUDA 12.4. Kernel 6.10.10.
> 
> I wonder if that's why.. I had `cudaSupport` enabled but ever since #339619 happened, enabling cuda support completely breaks my nix install altogether 😬

That might be the cause there then!  
That opencv issue broke my config too, but what I did was using nix why-depends to track what was depending on opencv (namely krita, obs, handbrake and monado) and temporarily transferring those stuff too a cudaless pkgs.
You could also try the other way around, keeping most stuff cudaless and just adding cuda to what you need (unless you have a reason for wanting cuda on everything (except on the broken stuff) like I do).



> If it helps any, I'm using the xamond version of the kernel too

I’m using the normal latest kernel
