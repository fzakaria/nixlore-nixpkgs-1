From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Mon, 01 Jul 2024 19:31:50 +0000
Message-ID: <323866.c2200877096@nixpkgs.nixlore.dev>
In-Reply-To: <323866@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#issuecomment-2200877096
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks good, thank you! I've been wanting to add XDG compliance for a while
> I assume you have tested the changes?

Admittedly, I have not tested with this exact patch. I created the patch out of a bunch of local overrides in a project. I'll try building it with overlayed changes from this PR.

> Nitpick: I think `substituteInPlace` is recommended over sed

Just to be clear, `substituteInPlace` does not allow for regexes. Would you be okay with unrolling `(as|gcc|g++)` to 3 similar copies of `--replace-fail`?

Edit: unrolled the regex and swapped gnused for `substituteInPlace`
