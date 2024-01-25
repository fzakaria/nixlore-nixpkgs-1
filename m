From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Thu, 25 Jan 2024 05:54:48 +0000
Message-ID: <275304.c1909404079@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-1909404079
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even easier reproducer:
>
> ```
> nix-build -A pkgsStatic.haskell.packages.ghc98.th-orphans
> 
> error: builder for '/nix/store/dibiy3qjbg2l5ahlqf28axfqz5xw91xn-th-orphans-static-x86_64-unknown-linux-musl-0.13.14.drv' failed with exit code 1;
>        last 10 log lines:
>        > /nix/store/20rsi77ny2i4i1rbd63h4392a245j5dz-gnutar-1.35/bin/tar
>        > No uhc found
>        > Running phase: buildPhase
>        > Preprocessing library for th-orphans-0.13.14..
>        > Building library for th-orphans-0.13.14..
>        > [1 of 2] Compiling Language.Haskell.TH.Instances.Internal ( src/Language/Haskell/TH/Instances/Internal.hs, dist/build/Language/Haskell/TH/Instances/Internal.o )
>        > [2 of 2] Compiling Language.Haskell.TH.Instances ( src/Language/Haskell/TH/Instances.hs, dist/build/Language/Haskell/TH/Instances.o )
>        >
>        > <no location info>: error:
>        >     Couldn't find a target code interpreter. Try with -fexternal-interpreter
>        For full logs, run 'nix log /nix/store/dibiy3qjbg2l5ahlqf28axfqz5xw91xn-th-orphans-static-x86_64-unknown-linux-musl-0.13.14.drv'.
> ```
That suggests that the GHC was not built as stage2 compiler, or some of the new cross target logic prohibits native codegen now as well.
