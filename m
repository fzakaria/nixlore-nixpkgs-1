From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.beta: 555.52.04 -> 560.28.03
Date: Sun, 04 Aug 2024 15:01:39 +0000
Message-ID: <329450.c2267573139@nixpkgs.nixlore.dev>
In-Reply-To: <329450@nixpkgs.nixlore.dev>
References: <329450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329450#issuecomment-2267573139
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > This breaks OpenCL and libva again for me (previously #325376 and #325378).
> > 
> > 
> > Looks like setting `open = false` fixes it.
> 
> It needs to be addressed before next release somehow, as it is with this PR having open by default will break every setup that uses pre-turing nvidia cards, users may not even notice problems immediately.

It looks like the nvidia-installer handles this through runtime inspection and having a list of device ids that aren't supported: https://github.com/NVIDIA/nvidia-installer/blob/560.28.03/nvGpus.h

The default SHOULD be open after this driver release, but I'm not sure we can do anything for older devices besides adding a release note that older devices should explicitly disable the open kernel modules.
