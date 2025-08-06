From: "DavidPesticcio" <DavidPesticcio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Wed, 06 Aug 2025 10:05:42 +0000
Message-ID: <387158.c3159027199@nixpkgs.nixlore.dev>
In-Reply-To: <387158@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#issuecomment-3159027199
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendi-github - is this any help? :thinking:

[https://unix.stackexchange.com/questions/717168/how-to-package-my-software-in-nix-or-write-my-own-package-derivation-for-nixpkgs#comment1511914_717169](https://unix.stackexchange.com/questions/717168/how-to-package-my-software-in-nix-or-write-my-own-package-derivation-for-nixpkgs#comment1511914_717169)

Re:
>
> According to (https://www.man7.org/linux/man-pages/man3/dlopen.3.html) `dlopen` should look at the `RUNPATH` defined in the executable, which we can influence with `patchelf --add-rpath ${lib.makeLibraryPath [<libs>]}`. I tried this, it does not work for some reason. `strace`-ing the program shows that it doesn't even try to look at the specified paths.
> ### Hardcode the library paths
>
> We could just add a patch to the package, which bypasses the complicated lookup procedure and just put our filepaths in there.
>
> What you would normally do in this case, as it seems from what I have read, is just patch the paths to the libraries in the `dlopen` call before building. In this case such an approach does not work, because the freac authors tried to be fancy and added multiple layers of abstraction to their project.
>
