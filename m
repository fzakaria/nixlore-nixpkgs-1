From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.generic: Self rpath prefix cannot handle spaces in $PWD
Date: Thu, 12 Jun 2025 13:37:30 +0000
Message-ID: <415892.c2966758398@nixpkgs.nixlore.dev>
In-Reply-To: <415892@nixpkgs.nixlore.dev>
References: <415892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415892#issuecomment-2966758398
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm able to define the argument in a bash array and have it working with a space in the directory name.

@amethys7dev Can you please elaborate on how were you able to pass an `rpath` containing space to linker? I might have missed something, but the only solution I found is to define `-rpath` flag in file and pass that file to linker via `ld @/path/to/file/` (works because ld parses options from that file a little differently).
