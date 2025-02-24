From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Mon, 24 Feb 2025 20:43:17 +0000
Message-ID: <275304.c2679601942@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-2679601942
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Yes, that is essentially what haskell.nix does with a [sledge hammer](https://github.com/input-output-hk/haskell.nix/blob/c4e38ee5d48befdc89a2b0b78434f6d98e3458c6/compiler/ghc/default.nix#L824-L828). I'm currently investigating whether we can possibly avoid this since it requires re-implementing parts of the cross logic ourselves or appeasing hadrian/autoconfs incorrect cross detection logic in cases like `pkgsMusl.pkgsStatic`. (Though of course, this whole TemplateHaskell business requires relying on stuff that one should not in case of proper cross…)
