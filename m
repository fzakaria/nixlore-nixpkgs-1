From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: set USE_DISTRIBUTED=1 so macOS includes torch.distributed
Date: Wed, 11 Dec 2024 10:22:24 +0000
Message-ID: <297293.c2535445397@nixpkgs.nixlore.dev>
In-Reply-To: <297293@nixpkgs.nixlore.dev>
References: <297293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297293#issuecomment-2535445397
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This increases the closure size from 467 MB to 1.55 GB, since a reference to the `apple-sdk` is sneaked into `lib/python3.12/site-packages/torch/share/cmake/Tensorpipe/TensorpipeTargets.cmake`.

I think we can just remove this file, unless there is a usecase where the CMake definition is relevant.
