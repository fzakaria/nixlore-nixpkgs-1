From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: necessity of `meta.mainProgram`
Date: Tue, 16 Jan 2024 12:40:41 +0000
Message-ID: <281276.c1893663834@nixpkgs.nixlore.dev>
In-Reply-To: <281276@nixpkgs.nixlore.dev>
References: <281276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281276#issuecomment-1893663834
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `meta.mainProgram` is also used in `lib.getExe` which has different constraints.

The argument for this I've seen and to which I nowadays agree is that you could guess the mainProgram based on pname (and indeed `nix run` does this) but, in pure Nix, there is no way to know whether that executable will actually exist in the built store path. `pkgs.foo` may simply not have a binary under `${pkgs.foo}/bin/foo` but `lib.getExe` would happily return that string. Using the result of that would lead to a confusing error at runtime.  
`nix run` can get away with guessing because it has access to the built path and can then display a sane error message. (Though even there I could see the argument that it probably shouldn't even try to do so.)

Additionally, implicit creation of `meta.mainProgram` implies that every package A. has executables and B. has an executable that would be considered its "main" program.  
I assert that this is not possible to determine automatically and must be done via manual human input.

My conclusion is that `meta.mainProgram` should explicitly be declared when a main program exists for these reasons, even if it's the same as `pname`.
