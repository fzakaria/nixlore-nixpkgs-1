From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable
Date: Tue, 10 Sep 2024 16:54:21 +0000
Message-ID: <341043.c2341481943@nixpkgs.nixlore.dev>
In-Reply-To: <341043@nixpkgs.nixlore.dev>
References: <341043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341043#issuecomment-2341481943
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version.h that cmake attempts to read does exist (`/nix/store/hg8miphrnqwp8j8p2czl1dns3157cy5b-nvidia-cccl-2.2.0/include/thrust/version.h`) and is referred in the `thrust-config-version.cmake` (at `/nix/store/hg8miphrnqwp8j8p2czl1dns3157cy5b-nvidia-cccl-2.2.0/lib/cmake/thrust/thrust-config-version.cmake`)
 with

```
file(READ "${_THRUST_VERSION_INCLUDE_DIR}/thrust/version.h" THRUST_VERSION_HEADER)
```
(the line with the reported error)

Maybe `cmake` changed and now the  `${_THRUST_VERSION_INCLUDE_DIR}` variable is evaluated differently ?
