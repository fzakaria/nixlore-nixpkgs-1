From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.torch: build torch.distributed on darwin
Date: Sun, 30 Mar 2025 22:49:28 +0000
Message-ID: <393885.c2764784641@nixpkgs.nixlore.dev>
In-Reply-To: <393885@nixpkgs.nixlore.dev>
References: <393885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393885#issuecomment-2764784641
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/297293 @FliegendeWurst suggested that the size of the closure could be reduced by removing a `.cmake` file. I am not sure what the implication of this could be though. Here's the comment for reference:

```
This increases the closure size from 467 MB to 1.55 GB, since a reference to the apple-sdk is sneaked into lib/python3.12/site-packages/torch/share/cmake/Tensorpipe/TensorpipeTargets.cmake.

I think we can just remove this file, unless there is a usecase where the CMake definition is relevant.
```

Should I do that?
