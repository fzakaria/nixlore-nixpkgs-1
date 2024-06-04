From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.tensorflowWithCuda
Date: Tue, 04 Jun 2024 20:34:43 +0000
Message-ID: <317090.c2148371942@nixpkgs.nixlore.dev>
In-Reply-To: <317090@nixpkgs.nixlore.dev>
References: <317090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317090#issuecomment-2148371942
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you see if:

* `pkgs.python3Packages.tensorflow-bin` works
* `pkgs.python3Packages.tensorflow-bin_2` works (actually this is TF2 right?)

You need to activate the `cudaSupport` to be true to get the actual GPU activation.

I suspect `tensorflowWithCuda` is just broken. A few years back there was no need to provide all those environment variables, the package **should just work**, if it doesn't I don't think the package maintainers have done it correctly. I reckon there should be some sort of shell hook that automatically sets up everything that is required so one can start hacking in a Python 3 shell immediately without messing with random env variables.
