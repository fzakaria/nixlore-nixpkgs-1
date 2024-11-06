From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: switch to apple-sdk_13
Date: Wed, 06 Nov 2024 23:15:37 +0000
Message-ID: <351778.c2460985033@nixpkgs.nixlore.dev>
In-Reply-To: <351778@nixpkgs.nixlore.dev>
References: <351778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351778#issuecomment-2460985033
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering should I just create additional package called torchWithMps, in similar fashion than there now exists torchWithCuda and torchWithRocm.

- I'd rather delete `torchWith{Cuda,Rocm}`, they're broken anyway (one has to rebuild dependencies like MPI with cuda/rocm too, and one shouldn't mix cuda pytorch with non-cuda rev dependencies; tldr one shouldn't use this attribute, one should just create a whole new consistent package set)
- There's no need for a separate attribute in case of MPS because we should just always enable it when it's supported, I assume it just comes with the box. Is there any hardware that wouldn't be supported by this mps torch?
