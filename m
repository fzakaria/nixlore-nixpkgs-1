From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add missing man output for cgitrc to cgit package
Date: Wed, 04 Dec 2024 19:01:00 +0000
Message-ID: <361724.c2518320514@nixpkgs.nixlore.dev>
In-Reply-To: <361724@nixpkgs.nixlore.dev>
References: <361724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361724#issuecomment-2518320514
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the `services.cgit.enable` toggle: https://arrakis.bitgnome.net/nipsy/git/nix/tree/hosts/arrakis/services.nix#n28

```
% hostname; man cgitrc
arrakis
No manual entry for cgitrc
```

I'm enabling the Samba service in the same way on the same host and those man pages work fine.  I maybe incorrectly assumed it had something to do with the missing man output.

Something seems wholly broken if the choices are either a working man page at a system level or a working man page within a nix-shell environment, but not somehow both.  Am I understanding you correctly?

I mean, this works in a pinch of course:

```
man /nix/store/wh3ycgmkq1nbgb43hl5irjkk4fqllvsc-cgit-1.2.3/share/man/man5/cgitrc.5.gz
```

But that isn't exactly intuitive to type.  And while an alias or shell function would be trivial to implement to track these down, I guess I'm confused why the cgit module is working in a seemingly contradictory manner to say `services.samba.enable` or `services.nfs.enable` which not only pull in their requisite, underlying packages (samba and nfs-utils, for example) but also have working man pages available at the system level to any user.

I had checked the nfs-utils package last night before opening this and saw the multiple outputs, including man, which I assumed was the only problem here with the cgit package not providing the man page in a regular shell.  But maybe I'm entirely wrong about why this man page isn't available in the first place?
