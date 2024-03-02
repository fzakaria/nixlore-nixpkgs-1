From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glibc: 2.38-44 -> 2.39-5
Date: Sat, 02 Mar 2024 14:58:40 +0000
Message-ID: <287594.c1974822524@nixpkgs.nixlore.dev>
In-Reply-To: <287594@nixpkgs.nixlore.dev>
References: <287594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287594#issuecomment-1974822524
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openobserve` seems OK as well to me.

Regarding swift (https://hydra.nixos.org/build/249763077/nixlog/12): the issue here is apparently glibc commit 64b1a44183a3094672ed304532bedb9acc707554 (marks `FILE*` arguments as nonnull in certain headers).
If I understand the compiler output correctly (https://hydra.nixos.org/build/249763077/nixlog/12), `fwrite`/`ferror` get an optional (i.e. nullable) type which is wrong now.
I can probably file a band-aid fix, but I don't swift well enough to build something that's supported on older glibcs as well.
cc @stephank @trundle @dduan @trepetti @dtzWill
