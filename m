From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlivePackages: init
Date: Mon, 06 May 2024 19:53:40 +0000
Message-ID: <289854.c2096795281@nixpkgs.nixlore.dev>
In-Reply-To: <289854@nixpkgs.nixlore.dev>
References: <289854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289854#issuecomment-2096795281
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @xworld21 Do you have any more specific references I can link to on this problem? I've send the TUNA people a link to this PR comment for now.

Unfortunately no. The issue must originate from the fact that these derivations have outputs `tex`, `texdoc` which are simply links to separate FODs; to make it harder, I set `passthru.tex`, `passthru.texdoc` to those FODs. It would be good to know if the problem comes from the symlink or from `passthru.tex`, and if creating an additional output first (e.g. `outputs = [ "donotinstall" "tex" "texdoc" ]`) is a plausible workaround.

By the way I noticed recently that there has been a discussion going on about 'package' vs 'derivation' which is very related to the issues I have been having https://github.com/NixOS/nix/issues/6507 – here TeX Live packages are unavoidably made of multiple FODs but should also be treated as single entities.
