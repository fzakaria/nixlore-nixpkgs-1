From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: fix cross-compile with python
Date: Wed, 20 Dec 2023 23:14:04 +0000
Message-ID: <275731.c1865262860@nixpkgs.nixlore.dev>
In-Reply-To: <275731@nixpkgs.nixlore.dev>
References: <275731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275731#issuecomment-1865262860
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi 
> Do you need a qemu hack because python gets interrogated at ./configure time? Sounds like a bug.

Yes, they are calling at `./configure` time this file:
https://github.com/bminor/binutils-gdb/blob/master/gdb/python/python-config.py

> I would normally expect something like ${python3} or ${pkgsHostHost.python3} as an interpreter to be embedded into gdb runnable on $host.

I agree. I could create "bash" script for this like here: https://sourceware.org/gdb/wiki/CrossCompilingWithPythonSupport
But I don't know ldflags/includes what we have in python.
