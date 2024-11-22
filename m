From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Fri, 22 Nov 2024 13:50:27 +0000
Message-ID: <358116.c2493815318@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2493815318
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `libgit2` is actually not the problem. I checked and the [implicit build](https://github.com/NixOS/nixpkgs/blob/3934cda54d1320d177197b14ae4fe4d94fccb9fb/pkgs/by-name/gi/gitstatus/package.nix#L25C19-L25C31) of `libgit2` with the overrides of the cmake flags succeeds and gives the desired `libgit2.a` in the nix store.

To me it really seems that even though `buildInputs` of `gitstatus` includes the (implicit build of) `libgit2`, the bintools-wrapper for some reason does not add the library's location to `NIX_LDFLAGS` under `x86_64-darwin`.

I can try to investigate this further, just waiting a bit to see whether @emilazy has an idea and can point me into the right direction.
