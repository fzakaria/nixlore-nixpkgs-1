From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker images built through `pkgsCross`+`pkgsMusl` contain build host artifacts
Date: Fri, 31 May 2024 20:59:05 +0000
Message-ID: <316114.c2142969690@nixpkgs.nixlore.dev>
In-Reply-To: <316114@nixpkgs.nixlore.dev>
References: <316114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316114#issuecomment-2142969690
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It feels like the cheapest fix here could be is to move `libgcc` output creation `preFixupLibGccPhase` from `preFixupPhases` list to `postFixupPhases` as `fixupPhases` does the actual stripping (via `fixupOutputHooks+=(_doStrip)`).
