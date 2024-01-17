From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: reliable downloads for large blobs (e.g. 4GiB)
Date: Wed, 17 Jan 2024 10:12:42 +0000
Message-ID: <281101.c1895494978@nixpkgs.nixlore.dev>
In-Reply-To: <281101@nixpkgs.nixlore.dev>
References: <281101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281101#issuecomment-1895494978
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently now tensorflow downloads all the cuda & cudnn libraries when using pip install tensorflow[and-cuda]

Note though, we're mostly concerned with the source-built `python3Packages.tensorflow{,WithCuda}`, not so much with the prebuilt wheels from pypi

> (cudnn doesn't work due to https://github.com/tensorflow/tensorflow/issues/62075)

Could you file a separate issue if you observe this with the source-based `python3Packages.tensorflowWithCuda`? Thanks

>  "${pkgs.linuxPackages.nvidiaPackages.stable}/lib

Offtopic, but note that on NixOS one should use `/run/opengl-driver/lib` (`addDriverRunpath.driverLink`) or `config.hardware.nvidia.package`, not `linuxPackages`

> What flags would you suggest adding to curlOpts?

I don't know exactly, something to reproduce axel's behaviour if possible

> I will try this with davinci-resolve

I just looked at `pkgs/applications/video/davinci-resolve/default.nix` briefly and I don't see it mention cuda btw?

---

To conclude, yes, `fetchurl` may fail, especially over an unreliable link, and the failure probability relates to the blob size. I'm not sure what is there to be done wrt this issue.

If you'd like specifically the unmaintained `cudaPackages.cudatoolkit` to use `axel/aria2c`, I'd approve a PR introducing this workaround
