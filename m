From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Wed, 08 Oct 2025 10:13:02 +0000
Message-ID: <380731.c3380803315@nixpkgs.nixlore.dev>
In-Reply-To: <380731@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#issuecomment-3380803315
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have been using this PR for a couple of days, and it works almost well. I have one issue: the agent doesn't report the Docker-related stuff because it doesn't have the right to do so.
> 
> ```
> DEBUG Containers err="Get \"http://localhost/containers/json\": dial unix /var/run/docker.sock: connect: permission denied"
> ```
> 
> I bypassed this by setting it to root, but this is obviously not a good method.

That makes sense, since a dynamic user is being used to launch the service. I found a [reddit post](https://www.reddit.com/r/docker/comments/z5hm75/docker_and_systemd_dynamicuser/) with the same problem, and it seems like using `SupplementaryGroups=docker` solves the problem. If the docker group can be set somewhere with an option, it would be even better to insert it into the option. I am not well versed in docker under NixOS, so maybe someone else can give a better solution. For example, if [`virtualisation.podman.dockerSocket.enable`](https://search.nixos.org/options?channel=unstable&query=virtualisation.podman) is enabled, I am not sure under which group the socket is made available?
But `SupplementaryGroups=docker` should fix the problem and if any further problems arise in the future, a separate PR can be made!

**EDIT**: maybe set the attribute `SupplementaryGroups=docker` only if docker is enabled in the options?
