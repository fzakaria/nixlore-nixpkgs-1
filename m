From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker `--gpus all` hangs due to segfault in ibnvidia-container.so while `--device nvidia.com/gpu=all` is fine?
Date: Fri, 31 Jan 2025 13:17:38 +0000
Message-ID: <371527.c2627320971@nixpkgs.nixlore.dev>
In-Reply-To: <371527@nixpkgs.nixlore.dev>
References: <371527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371527#issuecomment-2627320971
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks all for the report. Not sure what's causing the segfault in the runtime wrapper, will need to find time to debug. Regarding other comments:

> `--gpus=all` should either use the nvidia runtime or transparently use the CDI runtime.

That would be a feature request for upstream docker, not for nixpkgs

> rolling back the kernel to 6.6

I don't see any immediately obvious reason this should be related to the kernel, although we've no idea what's causing the segfault at this point

> As a side note, virtualisation.docker.enableNvidia probably shouldn't be phrased as deprecated for as long as --gpus all doesn't transparently use CDI yet.

IIRC runtime wrappers aren't really maintained upstream anymore. As for the NixOS module, the priority is to do at least one thing well (CDI). If you have the capacity to maintain the runtime  wrappers in a working condition, you're very welcome, but it'd be misleading to not advertise them as "deprecated"...
