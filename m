From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc962: could not execute: otool
Date: Tue, 21 Nov 2023 06:47:00 +0000
Message-ID: <267250.c1820330778@nixpkgs.nixlore.dev>
In-Reply-To: <267250@nixpkgs.nixlore.dev>
References: <267250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267250#issuecomment-1820330778
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the pointer, @cdepillabout. I could pinpoint the problem (which also manifests itself on x86_64-darwin BTW).

The hadrian build creates a bindist, which has to be configured again. Running `make install` generates the final `settings` file. The `configure` script of the bindist, however, does not care about the `OTOOL` env variable, but uses the `OtoolCmd` env variable instead... Same for `INSTALL_NAME_TOOL` vs. `InstallNameToolCmd`.

\edit: created an upstream issue here => https://gitlab.haskell.org/ghc/ghc/-/issues/24211
