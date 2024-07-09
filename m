From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inko: init at 0.15.0 & ivm: init at 0.5.0
Date: Tue, 09 Jul 2024 22:03:26 +0000
Message-ID: <325089.rc1671293138@nixpkgs.nixlore.dev>
In-Reply-To: <325089.rc1668128559@nixpkgs.nixlore.dev>
References: <325089@nixpkgs.nixlore.dev> <325089.rc1668128559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325089#discussion_r1671293138
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivm/package.nix b/pkgs/by-name/iv/ivm/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +
> +    wrapProgram $out/bin/ivm \
> +      --prefix PATH : ${lib.makeBinPath [ cargo llvm_16.dev stdenv.cc ]} \
> +      --prefix LIBRARY_PATH : ${lib.makeLibraryPath [

`LD_LIBRARY_PATH` doesn't work here, but `LIBRARY_PATH` probably isn't the best option either.
Afaik, `LD_LIBRARY_PATH` specifies where to find libraries at runtime, but the libraries provided here are needed at build-time (not the build-time of `ivm` itself, but the time when `ivm` builds `inko`).
I dislike using `LIBRARY_PATH` here because it seems to be a gcc specific variable, but I don't know how else to achieve this, and at least this way `ivm` works the way it's supposed to (i.e. `ivm install latest` downloads and builds the latest `inko` version, compiled with all the right dependencies and libraries).
