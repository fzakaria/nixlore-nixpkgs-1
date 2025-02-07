From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-desktop: Unable to utilize hardware acceleration for decoding
Date: Fri, 07 Feb 2025 05:40:41 +0000
Message-ID: <379807.c2641992362@nixpkgs.nixlore.dev>
In-Reply-To: <379807@nixpkgs.nixlore.dev>
References: <379807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379807#issuecomment-2641992362
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for submitting an issue.

I've checked this out on two of my intel systems and both seem to be able to utilize the iGPU just based on a what `nvtop` is reporting. A couple of interesting things I'll note that I don't think are related to the issue that you're having:

* The flatpak _does_ seem to play video a bit smoother on my slower/older coffee lake system because it's using more of my CPU. `btop` shows much higher utilization with the flatpak v.s. the nixpkgs. Not sure why the nixpkgs version is limiting itself but that's something I'll take a look at as well. Integrated GPU usage doesn't seem to be too different though.
* The Plex web app doesn't seem to be using either the iGPU or CPU very much. I think this is because of the "Direct Play" setting which  I can't seem to turn off for the web client. In this case, I think the server is doing the transcoding instead of the client, but I could be wrong about that.

Anyway, a few things you could try:

```bash
# Does this have trouble finding any drivers or report any problems.
nix-shell -p libva-utils --run vainfo

# You might need a couple of additional packages added to 
# hardware.graphics.extraPackages. My system includes the following:
[
  pkgs.intel-media-driver
  pkgs.intel-compute-runtime
  pkgs.vpl-gpu-rt
]
```

If any of these is helpful, let me know. I'll try to look into this a little more when I can and get back to you.
