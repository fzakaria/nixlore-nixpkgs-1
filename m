From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] config.rocmSupport: init option
Date: Tue, 14 Nov 2023 01:15:33 +0000
Message-ID: <267334.r1728525978@nixpkgs.nixlore.dev>
In-Reply-To: <267334@nixpkgs.nixlore.dev>
References: <267334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267334#pullrequestreview-1728525978
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this change, a global option analogous to `config.cudaSupport`, is a very natural step towards a reasonable level of ROCm support in nixpkgs, and can be merged as is.

We'll also be needing an analogue of `config.cudaCapabilities`, from which we could populate e.g. `gpuTargets` in `torch` whenever `rocmSupport` is `true`.

In future we might want to rename this option and the cuda options for better grouping and to warn users about incompatible combinations. When we get to that, it should be perfectly fine for us to setup the aliases that'd ensure backward compatibility.

CC @NixOS/rocm-maintainers


EDIT: For the sake of avoiding bike-shedding discussions about the exact structure of submodules and interactions betweeen the options, I think we can afford a deprecation cycle

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
