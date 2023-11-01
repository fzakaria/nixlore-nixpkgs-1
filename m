From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable multithreading for `xz` decompression
Date: Wed, 01 Nov 2023 13:33:43 +0000
Message-ID: <263446.c1788966013@nixpkgs.nixlore.dev>
In-Reply-To: <263446@nixpkgs.nixlore.dev>
References: <263446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263446#issuecomment-1788966013
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only issue i can see is if in the future busybox decides to implement this. Maybe add an assertion / test?

And test to catch when `busybox` implements `XZ_OPT` but not `--threads`?
Makes sense to me.

Where would you add such assertion/test?

Considering we already have 

https://github.com/NixOS/nixpkgs/blob/1be0f06072e91e3874e11d6fc00ebf8fb3e3bb3e/pkgs/os-specific/linux/busybox/default.nix#L55-L57
