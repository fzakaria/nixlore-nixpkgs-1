From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Remove all uses of `lib.mdDoc`
Date: Mon, 22 Apr 2024 13:50:31 +0000
Message-ID: <300735.c2069516429@nixpkgs.nixlore.dev>
In-Reply-To: <300735@nixpkgs.nixlore.dev>
References: <300735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300735#issuecomment-2069516429
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lorenzleutgeb you should only get this warning if the `lib.mdDoc` function is actually used somewhere within the code you're evaluating. Unfortunately, due to how `builtins.trace` works, there is no easy way to find out where that use site is, which can indeed be annoying if it's not in your own code but somewhere in your dependencies (indeed the definition of `lib.warn` in `lib/trivial.nix` [has a TODO item attached to it](https://github.com/NixOS/nixpkgs/blob/e8e9c5c3b1253e9347ff97a066a60746113cbfd8/lib/trivial.nix#L673-L674) that essentially says "figure out a way to show users where the warning came from").

but from quickly looking at your repo, a reasonable bet is that you're getting it since `dream2nix` [still has some uses of `mdDoc` in it](https://github.com/search?q=repo%3Anix-community%2Fdream2nix%20mdDoc&type=code), and you depend on it.
