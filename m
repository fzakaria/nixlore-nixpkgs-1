From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docopts: install shell helper script
Date: Mon, 16 Feb 2026 10:34:13 +0000
Message-ID: <379864.c3907697589@nixpkgs.nixlore.dev>
In-Reply-To: <379864@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864#issuecomment-3907697589
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 2, really? :scream: That's rough, never would have crossed my mind that a semi-official tool hasn't been ported by now. :eyes:

Re "postInstall script": [`substituteInPlace <filename> --replace-warn <needle> <haystack>`](https://nixos.org/manual/nixpkgs/stable/#fun-substituteInPlace) should do the trick.

I think you could also use `${BASH_SOURCE[0]}` and something like `realpath`to get the location of `docopt.sh` in the store and then use that to call the `docopt`from there via absolute path. But that seems less reliable than just patching the store path.

Sounds good overall, thanks!
