From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Mon, 22 Jan 2024 11:14:27 +0000
Message-ID: <279927.r1836226532@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#pullrequestreview-1836226532
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> am I right in reading into this https://github.com/NixOS/nixpkgs/issues/225912 that accessing the GPU in tests is not currently supported in nixpkgs

Yes, since we want to be able to build derivations on machines that have no GPUs as well, we disable the GPU-related checks during the build. There's an idea to declare them in e.g. dedicated passthru derivations marked with `requiredSystemFeatures` so that a selection of builders could be set up to expose GPUs in the sandbox

> Provided disabling tests for python311Packages.face-recognition is acceptable, I think this is ready for review/merge.

Yes. It's preferable to keep as many tests as possible on, and to do `pythonImportsCheck`. Some packages might fail even that if they eager-load the driver...

> `symlinkJoin`

Is expensive and discouraged, but I think you could only get rid of it once we had patched dlib to support `FindCUDAToolkit.cmake`

---

I'll probably have one more look a bit later, but overall looks good!

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
