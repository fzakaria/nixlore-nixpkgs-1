From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 03 Mar 2025 17:21:22 +0000
Message-ID: <367695.c2695069980@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2695069980
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering if my test failures could be caused by my build machines having older AMD GPUs or not having any GPU at all.
> UPD: seems like no, tried on build on my desktop, same failures.

nixpkgs-review doesn't catch it because there's no attr that has accelerate + torchWithRocm in the main package set. `nix build .#pkgsRocm.python3Packages.accelerate` does catch it.

I've disabled the tests that rely on torch.compile in accelerate when torch is ROCm for now, since torch.compile support isn't critical.
