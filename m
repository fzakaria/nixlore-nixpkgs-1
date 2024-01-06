From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torch cannot initialize CUDA
Date: Sat, 06 Jan 2024 13:18:08 +0000
Message-ID: <278976.c1879685177@nixpkgs.nixlore.dev>
In-Reply-To: <278976@nixpkgs.nixlore.dev>
References: <278976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278976#issuecomment-1879685177
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience sometimes stuff like that happens because the program can't find libcuda.so.1 and friends.

What I do is prefix the command with `LD_LIBRARY_PATH=/run/opengl-drivers/lib:$LD_LIBRARY_PATH`.
