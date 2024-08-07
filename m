From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Wed, 07 Aug 2024 15:38:41 +0000
Message-ID: <308097.c2273768017@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2273768017
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Tested this PR today. Found two things wrong:
> > ```
> > * ALVR dashboard wouldn't launch because a few X / OpenGL related things were missing. Added them.
> > 
> > * We seemingly weren't building the "streamer" (SteamVR driver) part. Hackily added that to the derivation.
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > You can find my branch with these fixes [here](https://github.com/jopejoe1/nixpkgs/compare/alvr-src...justinas:nixpkgs:alvr), feel free to pull them in.
> > At this point, I am able to stream to the headset, albeit only using software encoding. NVENC crashes with the following:
> > ```
> > 21:47:49.921119925 ERROR Encoder: cu->cuMemcpy2DAsync(&cpy, cuda_dev->stream) failed
> > 21:47:49.921504605 ERROR Encoder:  -> CUDA_ERROR_INVALID_VALUE: invalid argument
> > 21:47:49.921578803 ERROR Encoder: 
> > 21:47:50.198207015 ERROR error in encoder thread: Failed to transfer Vulkan image to CUDA frame Generic error in an external library
> > ```
> 
> Do you get image on the headset? I get the same error as you when using hardware encoding, but when using software encoding I get no image at all on the headset even tho steamvr vr view window shows image and the correct headset movement.
> 
> This was a [known issue on alvr](https://github.com/alvr-org/ALVR/wiki/Linux-Troubleshooting#black-screen-even-when-steamvr-shows-movement), but I already have that proposed fix applied and it doesn't work here even tho it works fine on current nixpkgs alvr (20.6.1)...
> 
> I wonder if the problem is on alvr's side or on this packaging's side

Okay nvm, this problem does happen on current nixpkgs ALVR - but only when using software decoding.

Disabling software decoding on this PR's alvr works too!! (not sure why 1st time it didn't work, but welp computers do be like that sometimes)

Sorry about that lmao
