From: "stratdev3" <stratdev3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman: drop slirp4netns which has been replaced by passt
Date: Thu, 26 Dec 2024 19:14:24 +0000
Message-ID: <313670.c2563038829@nixpkgs.nixlore.dev>
In-Reply-To: <313670@nixpkgs.nixlore.dev>
References: <313670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313670#issuecomment-2563038829
X-GitHub-Login: stratdev3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently upgrade to nixos 24.11, anormal amount of bugs for a major release... And so bug with podman.

> virtualisation.containers.containersConf.settings.network.default_rootless_network_cmd = "slirp4netns";

This is not working.

```
podman run --rm --name test --net=slirp4netns -it kroniak/ssh-client /bin/bash
Error: could not find slirp4netns, the network namespace can't be configured: exec: "slirp4netns": executable file not found in $PATH
```

To retrieve `slirp4netns` i have to add it to  `environment.systemPackages` and then it's ok.

At last, i use `slirp4netns` only to connect to host from container. 
I found a better way to do this in nixos 24.11 (podman v5.2.3) waiting for the [podman v5.3](https://linuxiac.com/podman-5-3-promises-an-enhanced-rootless-networking/) to be in the stable nixos repository

```
podman run --rm --name test -it --network pasta:--map-guest-addr,169.254.1.2 --add-host host.containers.internal:169.254.1.2 kroniak/ssh-client /bin/bash
```

- use the default `pasta` network but with a new parameter `map-guest-addr` which point to ip `169.254.1.2` (will be the default ip in v5.3)
- add host to map the famous `host.containers.internal` to ip.

Once inside the container, the host is reachable with `host.containers.internal` like it was in podman 4.x
