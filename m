From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: init at 1.3.7
Date: Wed, 26 Mar 2025 19:03:39 +0000
Message-ID: <383450.c2755480691@nixpkgs.nixlore.dev>
In-Reply-To: <383450@nixpkgs.nixlore.dev>
References: <383450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383450#issuecomment-2755480691
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The order of the attributes is kinda not the usual way to have them in nixpkgs. Usually it's pname, version, src, nativeBuildInputs, buildInputs, postFixup, meta

I'll fix this up shortly.

> 
> I also think that you can replace the 2 lines:
> 
> ```
>     wrapProgram $out/bin/buildbox-run-bubblewrap --prefix PATH : ${lib.makeBinPath [ bubblewrap ]}
>     ln -sf buildbox-run-bubblewrap $out/bin/buildbox-run
> ```
> 
> with one single line using `makeWrapper`.

As for this, the way Buildbox functions involves symlinking `buildbox-run-$BACKEND` to `buildbox-run` during installation phase.

I could just move it to a single line, but it might confuse the Buildbox folks when I upstream this derivation as a Flake to their source repo.
