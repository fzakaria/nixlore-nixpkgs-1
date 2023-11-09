From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Thu, 09 Nov 2023 16:29:16 +0000
Message-ID: <265735.c1804157689@nixpkgs.nixlore.dev>
In-Reply-To: <265735@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#issuecomment-1804157689
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The distro packaging story for the dependency pypdfium2 isn't fully figured out yet
> * The upstream build system currently does various network acceses during builds.
> * My patches provided fix that (via the standard solution of passing in everything that needs to be downloaded), but it would be better if they were smaller or not needed.

pypdfium2 TLDR (maintainer POV)
* It should be doable without patches by externalizing the data files generation instead of trying to put it in our upstream setupsrc (see new instructions https://github.com/pypdfium2-team/pypdfium2/#install-source-caller)
* Packaging pdfium separately first may be more advisable for a distro, which somewhat changes the pypdfium2 packaging story anyway (likely results in a different layout than a pdfium-binaries tarball - e.g. where would version info be stored at system level, and in which form?)

---

That said, here's another idea for what you're currently doing (bundling): Maybe you could just extract the data files from our wheels? The prebuilt tarball's origin shouldn't make much difference (I guess?, anyway), but using the wheel would relieve the necessity of dealing with ctypesgen/bindings and (most of) the version info for now.
