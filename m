From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidia.forceFullCompositionPipeline disables second monitor
Date: Sat, 14 Oct 2023 21:33:19 +0000
Message-ID: <261112.c1763186595@nixpkgs.nixlore.dev>
In-Reply-To: <261112@nixpkgs.nixlore.dev>
References: <261112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261112#issuecomment-1763186595
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When exporting the xserver configuration from nvidia settings, both monitors are in screen section metamodes:
```
    Option         "metamodes" "HDMI-0: nvidia-auto-select +1920+0, DVI-D-0: nvidia-auto-select +0+0"
```
but with `hardware.nvidia.forceFullCompositionPipeline = true`, no monitors are specified, so I assume only the first monitor it founds will work:
```
  Option         "metamodes" "nvidia-auto-select +0+0 {ForceFullCompositionPipeline=On}"
```
