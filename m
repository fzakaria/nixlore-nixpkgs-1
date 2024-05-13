From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update fontconfig propagatedBuildInputs
Date: Mon, 13 May 2024 15:25:48 +0000
Message-ID: <311273.c2107992807@nixpkgs.nixlore.dev>
In-Reply-To: <311273@nixpkgs.nixlore.dev>
References: <311273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311273#issuecomment-2107992807
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed that at least one package that I am building looks for `expat` for `fontconfig` which is trickled down from the `mpv` package
Here's a small working example:
https://gist.github.com/LovingMelody/23b0e05b0af5fb604532de5c912b5a1f

Running `file` on the resulting binary shows that it is not a static binary
```
ELF 64-bit LSB executable, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/apab5i73dqa09wx0q27b6fbhd1r18ihl-glibc-2.39-31/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped
```
This could just be an issue with how the project is packaged. When mentioning the message from cmake in matrix was advised to upstream from my overlay as this behavior doesn't seem to be correct.
