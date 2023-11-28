From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Gnupg Agent Service is un-usable when remotely logged in from via XRDP
Date: Tue, 28 Nov 2023 08:11:56 +0000
Message-ID: <270584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270584
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently I tried xrdping into my computer that had:

```
    programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
```

Running.

However I was not able to do a `git pull` or anything that would involve the ssh-agent.

I tried all sorts of workarounds, none worked. (From environment variable overrides to disabling the agent at runtime, or using various incantations involving `ssh-add`... etc).

The only thing that worked was to disable the agent entirely while I was xrdping into the system and do a nixos rebuild switch.

I think there needs to be some work done here to make sure that when the gnupg agent is running, any X program used to enter the pin should also appear automatically on the correct X display - assuming the X display could exist virtually via XRDP session.

I'm not too familiar with the systems involved, but this was a usability concern.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270584
