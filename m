From: "tvpdt" <tvpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch: pytorch uses unsupported versions of cuDNN
Date: Mon, 18 Mar 2024 13:52:27 +0000
Message-ID: <294111.c2003976062@nixpkgs.nixlore.dev>
In-Reply-To: <294111@nixpkgs.nixlore.dev>
References: <294111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294111#issuecomment-2003976062
X-GitHub-Login: tvpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I didn't include a repro was that they were all fairly involved. The easiest repro I have requires an [amazon ec2 P5 instance](https://aws.amazon.com/ec2/instance-types/p5/) (an `h100` instance):

```
import torch

torch.nn.RNN(10, 10, device="cuda");
```

And you'll get: `RuntimeError: CUDA error: unknown error`. This doesn't happen on other GPUs.
