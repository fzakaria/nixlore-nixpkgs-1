From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlx42: fix build with clang
Date: Tue, 14 Jan 2025 20:29:23 +0000
Message-ID: <373838.c2591042635@nixpkgs.nixlore.dev>
In-Reply-To: <373838@nixpkgs.nixlore.dev>
References: <373838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373838#issuecomment-2591042635
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> clang error:  argument '-Ofast' is deprecated; use '-O3 -ffast-math' for the same behavior, or '-O3' to enable only conforming optimizations [-Werror,-Wdeprecated-ofast]
make[2]: *** [CMakeFiles/mlx42.dir/build.make:98: CMakeFiles/mlx42.dir/src/mlx_exit.c.o] Error 1

given that they are compiling with `-Werror` this should be reported upstream so they can fix the problem -- they may not be aware that `-Ofast` implies `-ffast-math` which is one of the reasons this is depreciated.
