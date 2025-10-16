From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewer: incoming connection (Windows -> NixOS) doesn't work
Date: Thu, 16 Oct 2025 13:21:57 +0000
Message-ID: <404645.c3410872100@nixpkgs.nixlore.dev>
In-Reply-To: <404645@nixpkgs.nixlore.dev>
References: <404645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404645#issuecomment-3410872100
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this issue as well. Looking at the teamviewerd process with `sudo strace -p xyz -f &>/dev/stdout | grep exec` showed:

```
execve("/bin/sh", ["sh", "-c", "--", "su - raboof -c 'env'"], ...
```

That suggests it's the binary shelling out to 'sh' to get the users' environment. I tried adding a `su` to its path with:

```
systemd.services.teamviewerd.path = [ pkgs.shadow.su ];
```

This helps somewhat: the logs show:

```
su: Successful su for raboof by root
```

and strace shows indeed 'env' is executed and then a new 'TeamViewer_Desktop' invocation with `--IPCport 5939`. Sadly nothing *else* (seems to) happen(s).

Looking under the hood a bit, 5939 is the teamviewerd, and the `_Desktop` tool indeed connects to it and also seems to be contacting the gnome session through `/tmp/ICE-unix/1848`. There are some messages around IPC in /var/log/teamviewer, but not sure if that's cause or effect.
