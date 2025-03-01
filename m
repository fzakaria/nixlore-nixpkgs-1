From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] liblzf: init at 3.6
Date: Sat, 01 Mar 2025 20:47:29 +0000
Message-ID: <385666.c2692410582@nixpkgs.nixlore.dev>
In-Reply-To: <385666@nixpkgs.nixlore.dev>
References: <385666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385666#issuecomment-2692410582
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Autotools or CMake?

Debian, Ubuntu and conda-forge use CMake with a [CMakeList.txt](https://sources.debian.org/src/liblzf/3.6-4/debian/extras/CMakeLists.txt/) that is from Debian originally I think.

In Fedora there's a [big patch for the autotool files](https://src.fedoraproject.org/rpms/liblzf/blob/53da654eead51a24ac81a28e1b1c531eb1afab28/f/liblzf-3.6-autoconf-20140314.patch).

I decided to use Autotools but patch configure.ac and add a Makefile.am and pkg-config file since I that makes the changes rather small in comparison to upstream.

I'm open to converting to CMake if there's good reasons though :).
