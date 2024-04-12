From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gns3-server: fix ubridge support
Date: Fri, 12 Apr 2024 01:15:35 +0000
Message-ID: <303442.c2050795564@nixpkgs.nixlore.dev>
In-Reply-To: <303442@nixpkgs.nixlore.dev>
References: <303442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303442#issuecomment-2050795564
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still getting
```
Could not start auxiliary console process: [Errno 2] No such file or directory: 'script'
```

Seems to be this line of code:
https://github.com/GNS3/gns3-server/blob/5bab4131e186fbaa08943987fa9f7deb6a409642/gns3server/compute/docker/docker_vm.py#L530C1-L530C25

It looks like GNS3 depends on a `script` util, not included in NixOS by default.
[unixtools.script](https://search.nixos.org/packages?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=script) provides that util (as well as some others), but simply adding it to system environment doesn't seem to work, not sure why.

I guess it might require a patch to the package in order to work. Or it has to be available in the environment.
There are also some other commands it depends on (not a complete list):
* docker
* telnet
* vncviewer
* remote-viewer (spice)
