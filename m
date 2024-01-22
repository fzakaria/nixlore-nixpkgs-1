From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Mon, 22 Jan 2024 11:26:33 +0000
Message-ID: <279927.c1903804015@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#issuecomment-1903804015
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > am I right in reading into this #225912 that accessing the GPU in tests is not currently supported in nixpkgs
> 
> Yes, since we want to be able to build derivations on machines that have no GPUs as well, we disable the GPU-related checks during the build. There's an idea to declare them in e.g. dedicated passthru derivations marked with `requiredSystemFeatures` so that a selection of builders could be set up to expose GPUs in the sandbox
> 
> > Provided disabling tests for python311Packages.face-recognition is acceptable, I think this is ready for review/merge.
> 
> Yes. It's preferable to keep as many tests as possible on, and to do `pythonImportsCheck`. Some packages might fail even that if they eager-load the driver...
> 
> > `symlinkJoin`
> 
> Is expensive and discouraged, but I think you could only get rid of it once we had patched dlib to support `FindCUDAToolkit.cmake`
> 
> I'll probably have one more look a bit later, but overall looks good!

`symlinkJoin` isn't strictly necessary (I think), I just saw other packages examples doing it during my research and thought it was the expected pattern, happy to remove it if it's expensive. 

You also mentioned [here](https://github.com/NixOS/nixpkgs/pull/273665#discussion_r1423345518) that it might be worth splitting cuda packages up into `.lib`, `.dev` and `.static` and I just wanted to double check that is still the case?
