From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia-docker: unbreak the runc symlink
Date: Thu, 11 Jan 2024 03:57:06 +0000
Message-ID: <280087.r1814621146@nixpkgs.nixlore.dev>
In-Reply-To: <280087@nixpkgs.nixlore.dev>
References: <280087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280087#pullrequestreview-1814621146
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. In a future change, I would like to start using Nvidia's tooling for CDI (https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/cdi-support.html) that AFAIK would allow us to ditch using nvidia-container-runtime stuff altogether and just generate a single yaml file on bootup that describes the hardware, then the container runtime knows how to read that natively. Podman supports it well and it will be in docker v25 which should be released soon. I've gotten it working for jetson devices, but have yet to try it out on x86_64.

Reviewed-by: jmbaur <jmbaur@users.noreply.github.com>
