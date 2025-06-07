From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typstPackages.shiroa: shiroa CLI not being installed
Date: Sat, 07 Jun 2025 18:45:08 +0000
Message-ID: <414134.c2952868314@nixpkgs.nixlore.dev>
In-Reply-To: <414134@nixpkgs.nixlore.dev>
References: <414134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414134#issuecomment-2952868314
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your insights; that clarifies things considerably. As follow-up questions, I would like to ask:
>
> 1. Off the top of your head, do you know if it's possible to add a binary to the Typst Universe registry? Perhaps I could ask the Shiroa maintainer to upload it, which might then allow the current Nixpkgs code to fetch it. (Though, we'd still have the limitation of Typst not having an `--escape-shell` equivalent.)

I don't know about their policy but personally it doesn't make much sense to do it. This is because `shiroa-cli` acts like a generator to convert *.typ to *.htmls (which internally relies on `typst` compiler), and in my guess (although I haven't tried shiroa), `shiroa` Typst package is to help the CLI tool easier understanding *.typ files. With that being said, `shiroa-cli` an independent tool that depends on `typst` compiler, which shouldn't be in the Typst Universe registry with my current understanding of its role.

However it is possible to make `typst` cli tool be able to support installing third-party binaries, but not sure if people want that.

> 2. Is there any similar case where a package could/needs to be installed both as a "subpackage" (I'm unsure of the formal term for a package installed with the form `<package>.<subpackage>`) and as a standalone package?

Some `haskellPackages.*` provides standalone programs.

> 3. Does Nixpkgs have any policy about this kind of packaging, or would it be sufficient to send a new PR with a `shiroa-cli` package?

Yeah it makes sense to me to wrap `shiroa-cli` as a standalone Nixpkgs package.
