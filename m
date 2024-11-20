From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd service fails to start on unstable
Date: Wed, 20 Nov 2024 12:16:17 +0000
Message-ID: <344901.c2488431284@nixpkgs.nixlore.dev>
In-Reply-To: <344901@nixpkgs.nixlore.dev>
References: <344901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344901#issuecomment-2488431284
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, nerdsniped :D

The symlink is created by the `/etc/tmpfiles.d/var.conf` systemd tmpfile:

```
~ » cat /etc/tmpfiles.d/var.conf
(...)
L /var/run - - - - ../run
(...)
```

And we pull this file directly from systemd there:

https://github.com/NixOS/nixpkgs/blob/7bd7450b8240d5dd07892dbb841639e15ca27b6e/nixos/modules/system/boot/systemd/tmpfiles.nix#L265

Edit: so, in the end, replacing `L` with `L+` would be the solution for you, it'd override the target. However, you'd have to argue about that with upstream (systemd) https://github.com/systemd/systemd/blob/main/tmpfiles.d/var.conf.in#L12

I personally don't think it's such a good idea, but I won't die on this hill.
