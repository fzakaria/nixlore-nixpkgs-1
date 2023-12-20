From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape segmentation fault when exporting to PNG
Date: Wed, 20 Dec 2023 14:08:12 +0000
Message-ID: <274240.c1864536511@nixpkgs.nixlore.dev>
In-Reply-To: <274240@nixpkgs.nixlore.dev>
References: <274240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274240#issuecomment-1864536511
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stack traces reported by crash handlers often include the crash handler itself. The crash handlers also offer less details because they often do not resolve debug symbols. For that reason, I recommend using `bt` in `coredumpctl gdb`.

Either way, if you compare your trace starting on line marked `2#` with `#0` in mine, you will see matching lengths of sequences of function calls from the same libraries. Combined with the trigger being the same, I doubt you have a different crash.
