From: "tcurdt" <tcurdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS 23.11] Podman DNS resolution failure
Date: Thu, 25 Jan 2024 09:45:44 +0000
Message-ID: <272480.c1909771017@nixpkgs.nixlore.dev>
In-Reply-To: <272480@nixpkgs.nixlore.dev>
References: <272480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272480#issuecomment-1909771017
X-GitHub-Login: tcurdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You probably hat two networks configured in podman at some point and removed the first one. This is runtime config and thus state in podman which we do not control in the NixOS module. You can create a new podman network like `podman network create podman0` and remove the other one with `podman network rm podman1`.

```
$ podman network ls
NETWORK ID    NAME                         DRIVER
000000000000  podman                       bridge
fe01d110e98f  podman-default-kube-network  bridge
```

There is neither a `podman0` nor a `podman1` network.
I am wondering if this is rather due to the fact this is using `kube play`.

> > I guess opening the fw could be done dynamically (via systemd? during startup?). Really not a fan of that idea though.
> 
> This would also need to be done at runtime not only at service start since at any point new interfaces can be created by the user via the CLI/API. There would need to be a service that monitors the networks managed by the podman service.

True.

Unless the firewall rules can allow for a wildcard match that feels the cleanest (and only?) option.

Or how about just creating static rules for `podman0`, `podman1` and so on? And have the number be part of the podman config?
