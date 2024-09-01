From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winetricks: not working on WoW64 wine build, detection mechanism fails due to wrapper scripts
Date: Sun, 01 Sep 2024 19:45:22 +0000
Message-ID: <338367.c2323474471@nixpkgs.nixlore.dev>
In-Reply-To: <338367@nixpkgs.nixlore.dev>
References: <338367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338367#issuecomment-2323474471
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Create a link from `wine64` to `wine` somewhere in your PATH.

Looking at the original [diff of the relevant change](https://github.com/Winetricks/winetricks/commit/bcd7a182de58c983b65db7f922f73e559bccaa37) I was not sold on this workaround (since not only we'll be pretending to be a wine64 build, but also what about old-/new-style wow?), but looking at the [follow-up](https://github.com/Winetricks/winetricks/compare/c41fed43d8723fa027cf8116b823b55183f3801c..14156c0080484423594f3a3b4a0baa52e6b8d171), it looks like they made provisions for this case, and if debian is depending on this behavior, then they'll probably not change it overnight ...

Would we also need to do the same for `wineserver64`?

> Can we make a patch for nix in the meantime?

I'm certainly willing to review, if one gets made :-)
