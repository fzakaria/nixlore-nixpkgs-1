From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 17 Dec 2024 05:11:53 +0000
Message-ID: <365057.c2547522606@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2547522606
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is close, the linker defaults to cctools. I don't think we'd support changing these options much outside of Linux. It's just simpler enough to support as is outside of Linux.

It’s currently `cctools`, but I’m suggesting it ought to be `ld64` since that’s the actual linker being used. Given that there are other linkers available for Darwin (such as `lld` and `emerald`), it would be nice if changing the linker also worked for Darwin. (I assume changing `cc` to `gcc` is also expected to work? Is that potentially an alternative to using `gccStdenv`?)
