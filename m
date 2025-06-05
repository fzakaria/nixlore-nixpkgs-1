From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.1.8 -> 7.1.10
Date: Thu, 05 Jun 2025 11:24:30 +0000
Message-ID: <414106.c2943802544@nixpkgs.nixlore.dev>
In-Reply-To: <414106@nixpkgs.nixlore.dev>
References: <414106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414106#issuecomment-2943802544
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm getting an error when trying to launch a VM. I'm running with `virtualisation.virtualbox.enableKvm = false;` (the default). Any clue on what's going on here?
> 
> This seems like the virtualbox kernel modules are not loaded. Did you reboot after activating `virtualisation.virtualbox.host.enable` ?

I did. When I execute `lsmod | grep vbox`, I get this output:
```
❯ lsmod | grep vbox
vboxnetflt             40960  0
vboxnetadp             32768  0
vboxdrv               671744  2 vboxnetadp,vboxnetflt
```

Could it be because I also have `virtualisation.libvirtd.enable = true;`? Are these two options supposed to be mutually exclusive?
