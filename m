From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.{blackdiag,seqdiag,actdiag,nwdiag}: drop nose dependency
Date: Sat, 27 Jul 2024 17:03:20 +0000
Message-ID: <330396.c2254201108@nixpkgs.nixlore.dev>
In-Reply-To: <330396@nixpkgs.nixlore.dev>
References: <330396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330396#issuecomment-2254201108
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330396` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python311Packages.actdiag
- python311Packages.actdiag.dist
- python311Packages.nwdiag
- python311Packages.nwdiag.dist
- python311Packages.sphinxcontrib-actdiag
- python311Packages.sphinxcontrib-actdiag.dist
- python311Packages.sphinxcontrib-nwdiag
- python311Packages.sphinxcontrib-nwdiag.dist

  27 packages built:

- actdiag (python312Packages.actdiag)
- actdiag.dist (python312Packages.actdiag.dist)
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- blockdiag (python312Packages.blockdiag)
- blockdiag.dist (python312Packages.blockdiag.dist)
- nixpkgs-manual
- nwdiag (python312Packages.nwdiag)
- nwdiag.dist (python312Packages.nwdiag.dist)
- python311Packages.blockdiag
- python311Packages.blockdiag.dist
- python311Packages.seqdiag
- python311Packages.seqdiag.dist
- python311Packages.sphinxcontrib-blockdiag
- python311Packages.sphinxcontrib-blockdiag.dist
- python311Packages.sphinxcontrib-seqdiag
- python311Packages.sphinxcontrib-seqdiag.dist
- seqdiag (python312Packages.seqdiag)
- seqdiag.dist (python312Packages.seqdiag.dist)
- python312Packages.sphinxcontrib-actdiag
- python312Packages.sphinxcontrib-actdiag.dist
- python312Packages.sphinxcontrib-blockdiag
- python312Packages.sphinxcontrib-blockdiag.dist
- python312Packages.sphinxcontrib-nwdiag
- python312Packages.sphinxcontrib-nwdiag.dist
- python312Packages.sphinxcontrib-seqdiag
- python312Packages.sphinxcontrib-seqdiag.dist

The regressions are because of the `testcase_generator` removal; they break only on 3.11 because those packages also depend on nose and therefore have tests disabled on 3.12. That’s probably not a good situation to be in.
