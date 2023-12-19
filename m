From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Tue, 19 Dec 2023 14:22:11 +0000
Message-ID: <274161.c1862852082@nixpkgs.nixlore.dev>
In-Reply-To: <274161@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-1862852082
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to look for alternative solutions, @SuperSandro2000 and maybe you have time and interest to partake in finding them.

Inspecting [gnulib's `build-aux/prefix-gnulib-mk:26`](http://git.savannah.gnu.org/cgit/gnulib.git/tree/build-aux/prefix-gnulib-mk#n26) it runs `eval 'exec perl -wSx "$0" "$@"'` for some reason unclear to me the following error appears while trying to build groff from within a `nix develop` shell: `/nix/store/cic1hyg92ggj4swjp37phggvdacq2kz6-source/build-aux/prefix-gnulib-mk: line 26: exec: perl: not found`.

Inside and outside that build environment perl is `/usr/bin/perl`. Is there anything from nixpkgs that comes to your mind, that would change PATH in a way that it is no longer found by prefix-gnulib-mk?

Is there a way in nixpkgs with which `perl` could be substituted for a valid absolute path to the perl executable on the current system (for me on macos `/usr/bin/perl`)?

What are some of the things you'd try?
