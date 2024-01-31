From: "davidkna" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpv: 0.36.0 -> 0.37.0
Date: Wed, 31 Jan 2024 07:51:12 +0000
Message-ID: <270691.c1918565970@nixpkgs.nixlore.dev>
In-Reply-To: <270691@nixpkgs.nixlore.dev>
References: <270691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270691#issuecomment-1918565970
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode

>  I don’t know what `--skip-deps` is. It’s not listed in the man page. `-s` is short for `--sign`.

`--skip-deps` is a flag for `osxbundle.py` that the build-script uses, which prevents `osxbundle.py` from copying dynamic library dependencies into the bundle. Given the other description above, signing those files in addition to the main binary might suffice for replacing `--deep`.

> I also enabled Vulkan support after rebasing on master, though I don’t know how to tell if it’s working. 

I successfully tested vulkan support on macOS with `--gpu-api=vulkan --vo=gpu-next`.
