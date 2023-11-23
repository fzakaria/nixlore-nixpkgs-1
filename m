From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11: 545.29.02 -> 545.29.06
Date: Thu, 23 Nov 2023 21:09:40 +0000
Message-ID: <269262.c1824903356@nixpkgs.nixlore.dev>
In-Reply-To: <269262@nixpkgs.nixlore.dev>
References: <269262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269262#issuecomment-1824903356
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still waiting for official github releases, but I decided to see if I could convince the fetcher to fall back to nvidia's CDN.

The following code works, but depends on the implementation of `fetchFromGithub` using `fetchzip` internally which is kind of cursed:

```nix
  src = let 
    cdn = fetchFromGitHub {
      owner = "NVIDIA";
      repo = "nvidia-settings";
      rev = nvidia_x11.settingsVersion;
      inherit sha256;
    };
  in 
  cdn.override {
    urls = cdn.urls ++ [
      "https://download.nvidia.com/XFree86/nvidia-settings/nvidia-settings-${nvidia_x11.settingsVersion}.tar.bz2"
    ];
    url = "";
    # distributions use different compression, force unpack to guess
    extension = "tar.??";
  };
```
