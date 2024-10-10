From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: furnace: missing zenity/kdialog dependency
Date: Thu, 10 Oct 2024 20:33:54 +0000
Message-ID: <347757.c2405990005@nixpkgs.nixlore.dev>
In-Reply-To: <347757@nixpkgs.nixlore.dev>
References: <347757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347757#issuecomment-2405990005
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't save in furnace if zenity or kdialog is not installed.

You can use the built-in file dialogue, the error tells you how to switch to it.

> Zenity or kdialog should be given to the furnace, based on which DE is installed (in case of WMs, the smallest thing)

This is just not possible unless we make separate `furnace` packages for wrapping with zenity or wrapping with kdialog. And if we do that, then you would need to check every package you install that uses a mechanism like this to make sure you've installed the variant matching your environment.

I can ask on Matrix, but I think usually the package maintainer just picks one of the two, i.e. zenity, and makes that the only option. Our DEs don't seem to install zenity/kdialog either? :confused:
