From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: add libsForQt5.kio to propogatedBuildInputs
Date: Sun, 08 Dec 2024 16:21:19 +0000
Message-ID: <362949.c2526205145@nixpkgs.nixlore.dev>
In-Reply-To: <362949@nixpkgs.nixlore.dev>
References: <362949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362949#issuecomment-2526205145
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further testing: reproduced this problem with [transmission_3-qt](https://search.nixos.org/packages?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=transmission-qt) (doesn't show files or folders), but not with [libsForQt5.falkon](https://search.nixos.org/packages?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=falkon). Falkon includes kio in its inputs. Falkon works perfectly. Transmission doesn't, so it doesn't work at all.

> > Okay, I looked into the GNOME module and didn't find it set anything particularly relevant here. I also switched to GNOME myself and reproduced the error perfectly.
> 
> I didn't intend to suggest to suggest that the solution will be retrieved from imitating something done in the GNOME NixOS module, but rather, the Plasma 6 module, which uses `kio` for all kinds of purposes.

Right, sorry for misunderstanding! 

> 
> > Also, I am not using dolphin and don't have it installed. The dial dialog isn't provided by Dolphin as far as I know.
> 
> So which program is supposed to provide a file dialog in the desktop environment you are using? Is there any other graphical program that uses Qt and with which you are capable of opening such a file dialog?

There is no file manager that provides a file dialog. KDE/Qt apps afaik have always used kio, even on GNOME. It's not Dolphin. On the GNOME side, it's only recently that nautilus/gnome files provides the file dialog, before the latest release the file dialog was part of the GTK toolkit (still is). Some apps can be configured to use one or the other (e.g. Firefox) but that's a rare occurrence. These toolkit-specific dialogues look superficially similar to their desktop's file browser but they're not the same by any means.
