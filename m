From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook is incomplete
Date: Sun, 04 Feb 2024 15:09:37 +0000
Message-ID: <282749.c1925787850@nixpkgs.nixlore.dev>
In-Reply-To: <282749@nixpkgs.nixlore.dev>
References: <282749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282749#issuecomment-1925787850
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did run into this issue while manually patching electron in #285883.
The ANGLE libraries are dynamic libraries without a `.interp` section so they can only be dynamically loaded by another executable, but do have their own rpath.

However I'm not sure what the correct heuristic would be to identify ELF files that need patching.
