From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fpc-3.2.2 - darwin, but only in CI?
Date: Fri, 29 Nov 2024 00:12:45 +0000
Message-ID: <358328.c2506872308@nixpkgs.nixlore.dev>
In-Reply-To: <358328@nixpkgs.nixlore.dev>
References: <358328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358328#issuecomment-2506872308
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've narrowed it down. There are a few lines in `[…]-cctools-binutils-darwin-wrapper-1010.6/nix-support/add-local-ldflags-before.sh` in my local version of Nixpkgs (a04d33c0c3f1a59a2c1cb0c6e34cd24500e5a1dc) that were removed in b75c70282f91276908adf0f286437eadbb638119:

https://github.com/NixOS/nixpkgs/blob/a04d33c0c3f1a59a2c1cb0c6e34cd24500e5a1dc/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh#L89-L97

Adding those first two flags back into `NIX_LDFLAGS` manually seems to get `fpc` building properly on macOS on GitHub Actions (https://github.com/Rhys-T/nur-packages/commit/8745748066aa3f0ce86617a30933ff318f919827, [build](https://github.com/Rhys-T/nur-packages/actions/runs/12063625356/job/33639120383)). (I missed the Swift one at the end, but `fpc` doesn't seem to need it.)

Technically those lines weren't removed entirely. They're still there in the earlier stages of the bintools wrapper, but not in the final one that everything else uses. Unfortunately I don't understand the wrapper internals to know why it was removed, or whether or not re-adding it would be the right solution.

**Edit**: Well, adding that gets `fpc` itself to build, but the derivation _using_ `fpc` still doesn't build properly unless I also add the flags to it.
