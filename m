From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.torch: build torch.distributed on darwin
Date: Tue, 01 Apr 2025 12:54:16 +0000
Message-ID: <393885.c2769265502@nixpkgs.nixlore.dev>
In-Reply-To: <393885@nixpkgs.nixlore.dev>
References: <393885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393885#issuecomment-2769265502
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think moving to `cxxdev` won't help. The culprit is that `CppExtension` class that is used by packages like `torchvision` assumes the includes are co-located with the python code: https://github.com/pytorch/pytorch/blob/84c21d2147cdd095915bdc30457f7c1d0b1ed379/torch/utils/cpp_extension.py#L1469

Except patching `CppExtension` to honor `nix` store path for the include, we are left with an option to keep files where they are.
