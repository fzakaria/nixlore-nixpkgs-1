From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Mon, 13 Nov 2023 17:59:59 +0000
Message-ID: <267247.rc1391482873@nixpkgs.nixlore.dev>
In-Reply-To: <267247.rc1391442875@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev> <267247.rc1391442875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#discussion_r1391482873
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix

> Wouldn't a simple test that cudaPackages.cuda_compat exists, as we do here, be sufficient

Yes and no, e.g. cf. https://github.com/NixOS/nixpkgs/issues/266475. I'd say, we probably don't want the definition of `addOpenGLRunpath` to depend on the internals of the `cudaPackages` set, but it's OK if it depends on a top-level attribute like `config`. I haven't thought about this much though


> some packages are using e.g. the attribute addOpenGLRunpath.driverLink, so we must be careful to not change the interface of the derivation.

Yes
