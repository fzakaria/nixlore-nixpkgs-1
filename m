From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: compute DPI properly when Xft options are not used
Date: Thu, 14 Nov 2024 11:12:29 +0000
Message-ID: <350750.c2476068152@nixpkgs.nixlore.dev>
In-Reply-To: <350750@nixpkgs.nixlore.dev>
References: <350750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350750#issuecomment-2476068152
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, we [discussed](https://matrix.to/#/!beIEIecgxTicOYQoHW:gnome.org/$1qf4-XxaVi3bI36Ph2rNuy-ysjyNEACmK2gmt3j75_Y?via=gnome.org&via=matrix.org&via=fedora.im) it in GTK Matrix channel and the conclusion is that this patch is broken, and the issue is actually caused by missing runtime dependencies.

GTK depends on XSettings manager to get the proper DPI on X server. For example, on GNOME this will be handled by gnome-settings-daemon. If you are rolling your own desktop environment, you will need something like https://wiki.archlinux.org/title/Xsettingsd.
