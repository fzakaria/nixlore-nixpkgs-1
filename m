From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol.*: 1.3.0 -> 1.4.0
Date: Tue, 30 Jul 2024 10:07:02 +0000
Message-ID: <330480.c2257977689@nixpkgs.nixlore.dev>
In-Reply-To: <330480@nixpkgs.nixlore.dev>
References: <330480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330480#issuecomment-2257977689
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @OPNA2608 

> Can you tell me how the new Nvidia code is trying to find & use this NVML stuff? (Still don't have that hardware)

So, looks like we may need a patch/change for this. What I've discovered so far:
The nvml-wrapper rust library (aka the NVML rust binding) is using the `libloading` rust crate to dynamic load the library, if found. 

For linux it searches for `libnvidia-ml.so` set here: https://github.com/codifryed/nvml-wrapper/blob/main/nvml-wrapper/src/lib.rs#L158

Now, although the nvml-wrapper crate is not a standalone package in Nix, the official python bindings are, and they have a patch:

```
                        try:
+                            nvmlLib = CDLL("libnvidia-ml.so.1")
+                        except OSError:
+                            # Assume NixOS
+                            nvmlLib = CDLL("@driverLink@/lib/libnvidia-ml.so.1")
```
here: [pkgs/development/python-modules/nvidia-ml-py/0001-locate-libnvidia-ml.so.1-on-NixOS.patch](https://github.com/NixOS/nixpkgs/blob/35f02c744af354ff202ad829c803527b365d0ee5/pkgs/development/python-modules/nvidia-ml-py/0001-locate-libnvidia-ml.so.1-on-NixOS.patch)

I'm unsure of what `@driverLink@` is exactly doing, but maybe you have an idea.

Note, that we are currently using a fork of the nvml-wrapper library with fan control enabled, due to a lack of response from upstream. (hopefully that changes at some point) So we could make some adjustments pretty easily if needed.
