From: "dio-rz" <dio-rz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typstPackages.shiroa: shiroa CLI not being installed
Date: Fri, 06 Jun 2025 00:15:55 +0000
Message-ID: <414134.c2947166327@nixpkgs.nixlore.dev>
In-Reply-To: <414134@nixpkgs.nixlore.dev>
References: <414134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414134#issuecomment-2947166327
X-GitHub-Login: dio-rz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to make a binary available in your `$PATH`, use `environment.systemPackages`. If this is a home-manager issue, report there instead.

Neither `environment.systemPackages` should be strictly necessary for a binary to be accessible in my `$PATH`—as some binaries don't require system-wide availability—nor do I believe this to be a Home Manager issue. This seems more related to package declaration, making Nixpkgs the appropriate place to report it.

> `typstPackages` are packages from the Typst Universe registry. In the case of `shiroa`, it's CLI tool is not included in the registry, which need to be instantiated independently (which is your fix).
>
> A few other comments: `typst.withPackages` creates a typst binary linked with a set of declared packages. Instantiating `typst` and `typstPackages.*` separately requires you to manually link them together. It would be convenient to include the CLI tool when instantiate `typst` with `typstPackages.shiroa`. However, IMO, it doesn't align with the goal of `typst.withPackages` and since `typst` doesn't allow shell command like `--escape-shell` in Tex, it makes no sense to include other command-line tool with it. Having the CLI tool as an independent package makes more sense to me

Thanks for your insights; that clarifies things considerably. As follow-up questions, I would like to ask:

1. Off the top of your head, do you know if it's possible to add a binary to the Typst Universe registry? Perhaps I could ask the Shiroa maintainer to upload it, which might then allow the current Nixpkgs code to fetch it. (Though, we'd still have the limitation of Typst not having an `--escape-shell` equivalent.)
2. Is there any similar case where a package could/needs to be installed both as a "subpackage" (I'm unsure of the formal term for a package installed with the form `<package>.<subpackage>`) and as a standalone package?
3. Does Nixpkgs have any policy about this kind of packaging, or would it be sufficient to send a new PR with a `shiroa-cli` package?
