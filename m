From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2024-final -> 2025.20250603
Date: Thu, 03 Jul 2025 08:07:58 +0000
Message-ID: <413558.c3031300606@nixpkgs.nixlore.dev>
In-Reply-To: <413558@nixpkgs.nixlore.dev>
References: <413558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413558#issuecomment-3031300606
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I gave updating `texlive` a shot, but it seems like ConTeXt has been completely repackaged and isn't working anymore. I see mention of repackaging June 25 [here](https://git.texlive.info/texlive/commit/Master/tlpkg/bin?id=b0c372d63a7a0f884e98e0744f5850bd4bdb0337), but it looks like `context-texlive` disappears after [2025.06.07](https://texlive.info/tlnet-archive/2025/06/07/tlnet/archive/).

Yes, I was just looking into this as well.
The way context is packaged now is described [here](https://github.com/gucci-on-fleek/context-packaging/tree/master).
Possibly for nixpkgs we should update how luametatx is build [here](https://github.com/NixOS/nixpkgs/blob/f596e2141c241f5cca21188543cd4dcda32f2c3c/pkgs/tools/typesetting/tex/texlive/bin.nix#L539) to use the same revision that is also packaged as a compiled executable in TexLive now.
Alternatively, we could simply patchelf the packaged executable, but building from source might be cleaner.
