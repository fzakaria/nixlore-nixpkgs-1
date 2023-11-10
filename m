From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 10 Nov 2023 16:07:59 +0000
Message-ID: <263048.c1806013093@nixpkgs.nixlore.dev>
In-Reply-To: <263048@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#issuecomment-1806013093
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be best to add a conditional.
We want to keep ``openai-triton`` in ``propagatedBuildInputs`` if possible for ``torch.compile``.
If we absolutely cannot build ``openai-triton-llvm`` with ``aarch64``, then add guard the input in ``torch`` with ``(!stdenv.isAarch64)``.
Or maybe ``(!stdenv.buildPlatform.isaarch64)``. I can never remember if it's ``hostPlatform`` or ``buildPlatform`` that we want.
