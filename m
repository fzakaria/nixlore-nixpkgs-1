From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland from nixpkgs-unstable on 24.05
Date: Fri, 27 Sep 2024 19:50:35 +0000
Message-ID: <344759.c2379953420@nixpkgs.nixlore.dev>
In-Reply-To: <344759@nixpkgs.nixlore.dev>
References: <344759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344759#issuecomment-2379953420
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mixing channels is not supported by Nixpkgs, especially not for graphical applications. While it can work for leaf packages that do not have any hardware dependencies such as a GPU, it will almost certainly not work for system components such as a wayland compositor.

If you want the latest and greatest as soon as it becomes available, use nixos-unstable rather than NixOS stable. We will not be porting a newer version of libinput to 24.05 and it doesn't really make sense to port aquamarine either though that would at least be possible. 

In theory, you could port the newer libinput and aquamarine expressions yourself but that's a lot more effort than simply using nixos-unstable.
