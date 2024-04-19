From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers.cdi.dynamic.nvidia with docker_25 does not enable gpu use in containers
Date: Fri, 19 Apr 2024 16:27:46 +0000
Message-ID: <305312.c2066907416@nixpkgs.nixlore.dev>
In-Reply-To: <305312@nixpkgs.nixlore.dev>
References: <305312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305312#issuecomment-2066907416
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @collinarnett!

I didn't have the time to try to reproduce yet -- I do use podman myself. -- Looking at the source code, it seems that it needs to be enabled:

https://github.com/moby/moby/blob/615dfdf67264ed5b08dd5e86657bf0e580731cea/cmd/dockerd/daemon.go#L279-L281

Also documented in: https://docs.docker.com/reference/cli/dockerd/#enable-cdi-devices

Have you enabled it explicitly in the `daemon.json` or by some NixOS means (`virtualisation.docker.daemon.settings` maybe?)
