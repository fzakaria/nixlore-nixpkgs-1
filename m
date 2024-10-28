From: "Murazaki" <Murazaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE/SDDM fails to start on NVIDIA proprietary driver v560.35.03 + Kernel 6.11.0 (Could not initialize egl/EGL not available)
Date: Mon, 28 Oct 2024 09:35:27 +0000
Message-ID: <344167.c2441058360@nixpkgs.nixlore.dev>
In-Reply-To: <344167@nixpkgs.nixlore.dev>
References: <344167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344167#issuecomment-2441058360
X-GitHub-Login: Murazaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could not stay on 6.10 as I can´t rebuild with it "because it reached end of life upstream".
And KDE still crashing after a few minutes and refusing to reboot ?
Trying to switch to beta (565.57.01) like @djmaze.

no `nvidia-settings` build issue for me.

**Edit**: getting a nvidia driver mismatch issue...

**Edit**:  fixed by deactivating boot nvidia modules. (or you can use nvidia_x11_beta)

```
# boot.extraModulePackages = [ config.boot.kernelPackages.nvidia_x11 ];
boot.extraModulePackages = [ config.boot.kernelPackages.nvidia_x11_beta ];
```
