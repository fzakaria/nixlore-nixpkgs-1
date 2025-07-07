From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: passthru outputBin as `bin`
Date: Mon, 07 Jul 2025 14:17:20 +0000
Message-ID: <418439.c3045383975@nixpkgs.nixlore.dev>
In-Reply-To: <418439@nixpkgs.nixlore.dev>
References: <418439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418439#issuecomment-3045383975
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It would force derivation authors have to address the silent footgun.
>
> I don't think there's a good solution for them at that point.

"address" was a poor choice of words on my part, perhaps "avoid" is more fitting.

Rather than re-architect cross or its semantics, I think it is easier to state in the error message that `meta.mainProgram` only supports `bin`, `out` or whatever else the first output is named, and that we recommend they simply do not set `mainProgram` at all. If the package author _really_ wants to `nix run` or `lib.getExe` anything in `dev` it then the binary must be moved/symlinked to `bin` or `out`. When attempting to do so the hostPlatform/buildPlatform differences becomes way more obvious to the reviewer.
