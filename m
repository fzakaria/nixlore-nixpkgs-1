From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-base: fix compilation
Date: Tue, 23 Jul 2024 22:06:21 +0000
Message-ID: <329452.c2246393591@nixpkgs.nixlore.dev>
In-Reply-To: <329452@nixpkgs.nixlore.dev>
References: <329452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329452#issuecomment-2246393591
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We did some more digging, and while trying to build the gnome and plasma tests I uncovered a bunch of other binaries failing to build. I started changing some of these dependencies to `wayland.bin`, but it's getting a bit too much.

It's unclear why "build systems" (CMakes' find_program`) pick up the host executable instead of the build executable.

Also, the interaction between wayland-scanner, wayland.bin etc are still a bit unclear, we don't quite understand why we seem to be shipping our own custom `wayland-scanner.pc` file in waylands' `bin`, alias `wayland-scanner` to `wayland.bin` etc, and why we cannot just replace most of this with only `wayland`, without the additional nixpkgs attributes and custom `.pc` file. (cc @primeos, @K900  )

However, we don't want to keep staging broken while doing this research, so let's revert the wayland change for now.
