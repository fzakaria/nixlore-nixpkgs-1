From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlivePackages: add homepage
Date: Sun, 26 May 2024 19:40:44 +0000
Message-ID: <314355.r2079776372@nixpkgs.nixlore.dev>
In-Reply-To: <314355@nixpkgs.nixlore.dev>
References: <314355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314355#pullrequestreview-2079776372
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have looked into this a bit more carefully. This will set an invalid homepage for quite a few packages, for instance cjkutils and latex-bin.

To add the home pages correctly, you need to modify `tl2nix.sed` in order to preserve the following info from `texlive.tlpdb`: the `catalogue` attribute if present (for when `pname` differs from the CTAN name, such as cjkutils), and if there are any `catalogue-` attributes at all, say with `hasCatalogue = true;` (to recognise non-CTAN packages such as latex-bin). Then set the homepage to either `https://ctan.org/pkg/${catalogue}`, `https://ctan.org/pkg/${pname}` according to those values.

@yVieta please let me know if you want to give it a try! However be warned that adding `hasCatalogue = true;` will be quite tricky – you'll need to do a sed loop, like for formats and hyphenation patterns, because you need to print `hasCatalogue = true;` only once, while you also need to parse `catalogue-license` and `catalogue-version` as we do now. Otherwise I'll find a moment to do it myself in a new PR.
