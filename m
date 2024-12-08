From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: add libsForQt5.kio to propogatedBuildInputs
Date: Sun, 08 Dec 2024 17:05:15 +0000
Message-ID: <362949.c2526235105@nixpkgs.nixlore.dev>
In-Reply-To: <362949@nixpkgs.nixlore.dev>
References: <362949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362949#issuecomment-2526235105
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can testify that I don't even have `libsForQt5.kio` (nor any dophin related derivation) in my `/nix/store` on both my GNOME NixOS machine and on the NixOS-WSL, and as said before `picard` works fine for me on both of them. It uses this dialog on the WSL:
> 
> ![image](https://private-user-images.githubusercontent.com/10998835/393624043-507db545-f013-41be-8f3b-f0c136f44f2b.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MzM2NzYzODIsIm5iZiI6MTczMzY3NjA4MiwicGF0aCI6Ii8xMDk5ODgzNS8zOTM2MjQwNDMtNTA3ZGI1NDUtZjAxMy00MWJlLThmM2ItZjBjMTM2ZjQ0ZjJiLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDEyMDglMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQxMjA4VDE2NDEyMlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTJlZjFiOGZhMjMwNTBiMDQ1MjQ1MjkxM2FhMWMxMmY1MDRkOWRiOWRjMGMwOTJhOGYzY2Q1ODJjNTMxMzJhOTQmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.SIdIQks7AJAkbvpXyL0rWIJkxOWW37NEGU3rsUx7few)

Are you on unstable or 24.11? For reference, this was never a problem for me on 24.05, not sure _why_ that is, but I was a frequent Picard user for quite some time earlier this year, haven't used it since switching over to unstable.
> 
> And after I'll post this comment I'll add here an image of how it looks like on GNOME for me:
> 
> > ![image will be uploaded shortly... ](...)
> 
> > There is no file manager that provides a file dialog.
> 
> You mean that on _your_ setup, you chose to not install any file manager like dolphin or nautilus or alike?
> 
> > KDE/Qt apps afaik have always used kio, even on GNOME. It's not Dolphin.
> 
> I'm not sure I understand the phrasing here, but on my GNOME NixOS machine I am sure it is not dolphin that I'm using, nor kio, per the lack of these derivations in my `/nix/store` and the looks of it in the 2nd image attached above (will be present after I'll edit the message from the other machine).
> 
> > On the GNOME side, it's only recently that nautilus/gnome files provides the file dialog, before the latest release the file dialog was part of the GTK toolkit (still is). Some apps can be configured to use one or the other (e.g. Firefox) but that's a rare occurrence. These toolkit-specific dialogues look superficially similar to their desktop's file browser but they're not the same by any means.
> 
> It seems that you know about this subject more then I am, but my conclusion from what you write and from my experiences on the 2 different NixOS machines I tested, is that file dialogs should be different per Desktop environment and that the desktop environment should decide which file dialog to use by default for applications; And hence it is your responsibility to decide on a file dialog program for your setup - because the hyperland NixOS module doesn't set a default one.

Okay, I think I have discovered the issue here!

Let me backtrack. On KDE, kio provides network-transparent access to files. It is used by both Dolphin and the KDE file dialog, which are separate projects and code bases. There is no way to simply select a default file manager and have it use that, because file dialogs generally aren't using the file manager. These are totally separate projects (until recently, when GNOME decided to replace the GTK4 dialogue with a nautilus-derived one), anyway....

The issue concerns Qt environment variables.

```
@aly ➜ ~ echo $QT_QPA_PLATFORMTHEME
kde
@aly ➜ ~ 
``` 

Qt apps are capable of using a number of file dialogs, turns out, but these have nothing to do with file managers like Dolphin or Nautilus or Nemo.

If I clear the variable (set it to ""), I get a Qt dialog like the one you post.
![image](https://github.com/user-attachments/assets/630a317d-88be-49b7-a6ad-a7605ba986f7)

If I set it to 'gtk3', I get this:

![image](https://github.com/user-attachments/assets/e0537fc1-22e1-4ba5-ae08-fc9f67a52145)

The problem only shows up when the Platform Theme is set to 'kde', which a lot of people do because it offers better theming for KDE/Qt apps.

So you're right, it's not specific to Picard. There's just no mechanism to fall back here, and setting `qt.platformTheme = "kde";` doesn't actually install kio, so file dialogs are broken unless you do. Makes sense why it wasn't noticed. Thank you for trying to reproduce this! I think I might know where to solve the issue now, it's definitely with the Qt module. We can probably close htis.
