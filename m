From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlivePackages: init
Date: Sun, 05 May 2024 19:21:41 +0000
Message-ID: <289854.c2094919609@nixpkgs.nixlore.dev>
In-Reply-To: <289854@nixpkgs.nixlore.dev>
References: <289854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289854#issuecomment-2094919609
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, Hydra is building the texdoc containers successfully, but they do not make it to the binary cache, which was the entire point of this PR!

Weirdly enough, packages that are *only* documentation have made it to the binary cache (e.g. amsmath-it). My current theory is that Hydra confuses `texlivePackages.XXX` with `texlivePackages.XXX.tex`, sees that the latter is already in the cache, and does not bother to copy the new outputs.
