From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Wed, 21 Feb 2024 20:41:24 +0000
Message-ID: <284507.c1957874521@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#issuecomment-1957874521
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I'm noticing is that the generated cdi file is not symlinked to /etc/cdi/nvidia.yaml as described in the [nvidia docs](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/cdi-support.html#procedure). This doesn't seem to be an issue but higher level tooling (like the nvidia-operator for k8s) might have issues with this. I'd expect this to be solvable on the side of said tooling though, so this seems fine to me (and we can always change this later).

We'll have to check with the nvidia-operator and other components, but in principle both /etc/cdi and /var/run/cdi should be inspected by the runtimes (according to the CDI spec, prioritizing /var/run/cdi over /etc/cdi).

With this implementation, users can provide their static configuration, that is placed under /etc/cdi, and the "dynamic configuration", that is only implemented for nvidia (as of today) will place the dynamic configuration under /run/cdi (to which /var/run is linked to in NixOS.)
