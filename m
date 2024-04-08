From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix GTK4 apps relying on gtk-update-icon-cache
Date: Mon, 08 Apr 2024 19:45:48 +0000
Message-ID: <302605.c2043524370@nixpkgs.nixlore.dev>
In-Reply-To: <302605@nixpkgs.nixlore.dev>
References: <302605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302605#issuecomment-2043524370
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linsui Right, I can ape the patch, I’m just trying to understand what’s being fixed (and going to need to explain that to the maintainer).

So if I’ve understood this correctly: there is `gtk-update-icon-cache` in Gtk 3 and `gtk4-update-icon-cache` in Gtk 4, and they maintain largely the same thing in compatible ways, so we want people to stop calling the Gtk 3 tool by name when they are building/installing a Gtk≠3 app (because pulling in Gtk 3 as a dependency is silly).
