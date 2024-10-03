From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: compile r-torch from source
Date: Thu, 03 Oct 2024 06:26:16 +0000
Message-ID: <344593.c2390621795@nixpkgs.nixlore.dev>
In-Reply-To: <344593@nixpkgs.nixlore.dev>
References: <344593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344593#issuecomment-2390621795
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After patching `Kineto`, further errors were thrown by `ATen`, then by `c10`.

Tensorboard failed to build if I overrode `stdenv` for the entire python package set. It seems like Tensorboard is pulled in as a binary wheel, so it looks for GCC13 libraries even if `stdenv = gcc11Stdenv`. The error was more specifically with `protobuf`, but I couldn't tell whether the python package `pkgs.pythonPackages.protobuf` or the library `pkgs.protobuf` were failing to link to `GLIBCXX`.

The current code in this PR does not override `stdenv` for the python package set, and just set cudaPackages to 11.8 for `pytorch` and `magma`. I have added patches to `pytorch` to deal with compile errors as they came up.

The current issue is that the build for `pytorch 2.0.1` breaks, but I can't find any more build errors. It fails while building `ATen`.

UPDATE: while re-running the build to get a build log to attach, I saw the errors this time. It appeared that there were issues with <cstdint> not being included in a file again, so uint8_t was not defined, but because it was part of an `enum` declaration, the error message was different. The file causing trouble was `quantization_type.h`.
