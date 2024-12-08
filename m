From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: add libsForQt5.kio to propogatedBuildInputs
Date: Sun, 08 Dec 2024 16:41:20 +0000
Message-ID: <362949.c2526212572@nixpkgs.nixlore.dev>
In-Reply-To: <362949@nixpkgs.nixlore.dev>
References: <362949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362949#issuecomment-2526212572
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can testify that I don't even have `libsForQt5.kio` (nor any dophin related derivation) in my `/nix/store` on both my GNOME NixOS machine and on the NixOS-WSL, and as said before `picard` works fine for me on both of them. It uses this dialog on the WSL:

![image](https://github.com/user-attachments/assets/507db545-f013-41be-8f3b-f0c136f44f2b)

And after I'll post this comment I'll add here an image of how it looks like on GNOME for me:

![image](https://github.com/user-attachments/assets/4018d2a0-f430-4e94-a710-d95007de2883)

> There is no file manager that provides a file dialog.

You mean that on _your_ setup, you chose to not install any file manager like dolphin or nautilus or alike?

> KDE/Qt apps afaik have always used kio, even on GNOME. It's not Dolphin.

I'm not sure I understand the phrasing here, but on my GNOME NixOS machine I am sure it is not dolphin that I'm using, nor kio, per the lack of these derivations in my `/nix/store` and the looks of it in the 2nd image attached above (will be present after I'll edit the message from the other machine).

> On the GNOME side, it's only recently that nautilus/gnome files provides the file dialog, before the latest release the file dialog was part of the GTK toolkit (still is). Some apps can be configured to use one or the other (e.g. Firefox) but that's a rare occurrence. These toolkit-specific dialogues look superficially similar to their desktop's file browser but they're not the same by any means.

It seems that you know about this subject more then I am, but my conclusion from what you write and from my experiences on the 2 different NixOS machines I tested, is that file dialogs should be different per Desktop environment and that the desktop environment should decide which file dialog to use by default for applications; And hence it is your responsibility to decide on a file dialog program for your setup - because the hyperland NixOS module doesn't set a default one.
