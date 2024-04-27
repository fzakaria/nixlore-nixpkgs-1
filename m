From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.0.0 -> 2.2.2
Date: Sat, 27 Apr 2024 14:32:56 +0000
Message-ID: <302427.c2080794503@nixpkgs.nixlore.dev>
In-Reply-To: <302427@nixpkgs.nixlore.dev>
References: <302427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302427#issuecomment-2080794503
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It worked before the push, and now it failed again. 
The failure seems to be a lack of libomp.dylib, which i assume is builder dependent.
Pytorch darwin assumes libomp (https://github.com/pytorch/pytorch/issues/20030) which should be provided by llvmPackages.openmp. If the binaries are patched with this we should get a more hermetic runtime closure
