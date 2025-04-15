From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Tue, 15 Apr 2025 16:42:19 +0000
Message-ID: <398653.c2806814209@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#issuecomment-2806814209
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> setupHook is run in nix build/develop/shell, it has no side effect if you install pocl in your nixos system

Hmm... if I open a `nix develop` shell for a project that uses pyopencl I *typically* would want to use my GPU as the OpenCL device (via Rusticl/ROCm or the NVIDIA driver, whatever I have set up at the system level). If this change would make me instead get pocl that would be a bit inconvenient. On the other hand, it would still be neat to have automagically as a fallback if there is no OpenCL runtime installed....
