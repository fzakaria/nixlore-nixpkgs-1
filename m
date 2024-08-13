From: "Goorzhel" <Goorzhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Tue, 13 Aug 2024 04:37:03 +0000
Message-ID: <288037.c2285324149@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-2285324149
X-GitHub-Login: Goorzhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A brief web-search reveals [a plugin for AMD GPUs](https://github.com/ROCm/k8s-device-plugin), but I need more time to look into that.

Little did I know that _is_ the official AMD plugin. I made a one-node `k3s` cluster of my desktop and installed the plugin's Helm chart—and that's all I needed. One unit of `amd.com/gpu` became available, without any abstruse hacks like my Nvidia odyssey above.

Some caveats:
1. Like the Nvidia device plugin, the AMD one hands out whole-GPU leases by default. Unlike the Nvidia plugin, [this is non-configurable](https://github.com/ROCm/k8s-device-plugin/issues/66). 
2. No news on [CDI support](https://github.com/ROCm/container-toolkit/issues/127) yet.
3. On a Jellyfin pod, [with VAAPI selected](https://jellyfin.org/docs/general/administration/hardware-acceleration/amd/), I got ~20 fps transcoding 2160p HEVC to AVC—in memory. The same video on a magnetic ZFS pool in my main cluster went through NVENC at ~200 fps.

EDIT: Same story with Intel GPUs. All one needs is the [device plugin](https://github.com/intel/intel-device-plugins-for-kubernetes/blob/v0.30.0/cmd/gpu_plugin/README.md#install-with-nfd), which I've been using for more than a year.
