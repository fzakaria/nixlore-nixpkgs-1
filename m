From: "luna-1024" <luna-1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt310: init at 1.0.1
Date: Sun, 05 May 2024 20:55:38 +0000
Message-ID: <309096.c2094947549@nixpkgs.nixlore.dev>
In-Reply-To: <309096@nixpkgs.nixlore.dev>
References: <309096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309096#issuecomment-2094947549
X-GitHub-Login: luna-1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there! I am the author of the referenced inflight Brother printer PR.

I think your issue would be fixed by adding `--set-rpath ${ lib.makeLibraryPath [ pkgsi686Linux.stdenv.cc.cc ] }` to the `patchelf` command for `brdcpt310filter` (the other binary doesn't need it). This completely bypasses the purpose of the `autoPatchelfHook` though.

As someone also new to packaging, I haven't figured out if `autoPatchelf` can be made to properly recognize the architecture difference between x86_64 and i686. From my attempts, it does not seem to. I see that you have the package `stdenv.cc.cc` in `buildInputs` to feed to `autoPatchelf`, but for your package the x86_64 build would reference the wrong architecture (it is the build architecture not the binary architecture). Possibly the i686 version in `buildInputs` would work as an alternate solution. And if it works, it probably would not fix the need of the interpreter patch workaround.
