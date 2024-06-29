From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting SDDM/KDE Plasma 6 on NVIDIA proprietary driver crashes
Date: Sat, 29 Jun 2024 23:46:32 +0000
Message-ID: <323396.c2198375237@nixpkgs.nixlore.dev>
In-Reply-To: <323396@nixpkgs.nixlore.dev>
References: <323396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323396#issuecomment-2198375237
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The mesa NVK driver prints that warning on load, even if it is never actually used.
> 
> Would it still be logging this? Trying to create a swapchain through zink suggests to me it's not going through NVIDIA.
> 
> ```
> sddm-helper-start-wayland[1984]: "MESA: error: zink: could not create swapchain\n"
> ```

No that is a different issue, I believe that indicates SDDM is trying to use vulkan through zink as an opengl provider.

Does it work if you disable PRIME and use just a single driver? Might be related to cross-driver weirdness.
