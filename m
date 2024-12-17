From: "gmodena" <gmodena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running flatpak applications on NixOS crashes with segmentation fault
Date: Tue, 17 Dec 2024 08:25:55 +0000
Message-ID: <365726.c2547788959@nixpkgs.nixlore.dev>
In-Reply-To: <365726@nixpkgs.nixlore.dev>
References: <365726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365726#issuecomment-2547788959
X-GitHub-Login: gmodena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never encountered this issue on amd64_x86-linux and 24.05.  FWIW I tired running the apps you mention in a vm (NixOS 24.05, Gnome) and everything works.

The output of `flatpak-coredumpctl` seems to indicate that `flatpak` itself is crashing, not a process inside its sandbox. I think what you want to do here is analyze `flatpak`'s (the binary) coredump with, for example:
```
gdb --args flatpak run io.freetubeapp.FreeTube
```
You might need to enable https://nixos.wiki/wiki/Debug_Symbols to get meaningful output.

My first hunch, though, would be something broken in your runtime or user session.

A couple of ideas to help troubleshoot:

1. When you start the apps via desktop UI,  dyou see anything in the system logs (`journalctl -xe | grep flatpak`)?
2. Can you replicate the segfaults both with system (`flatpak install ...`) and user (`flatpak install --user ...`) installations?
3. Could you share the runtimes you have installed? `flatpak list --runtime`
4. Do you have a discrete GPU installed? What drivers are you using?
5. Did you try installing the application with another user and/or desktop environment?
