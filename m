From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Wed, 31 Jul 2024 20:08:53 +0000
Message-ID: <318614.rc1699047826@nixpkgs.nixlore.dev>
In-Reply-To: <318614.rc1698067581@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.rc1698067581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1699047826
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh

> AFAIU the way we'd use it is we'd replace conditionals such as
> 
> https://github.com/NixOS/nixpkgs/blob/e20e12a9c76a453974c3e1f9434cfe14569f3f01/pkgs/build-support/setup-hooks/auto-patchelf.sh#L59
> 
> https://github.com/NixOS/nixpkgs/blob/e20e12a9c76a453974c3e1f9434cfe14569f3f01/pkgs/build-support/setup-hooks/auto-patchelf.sh#L64
> ...with the simpler `concatTo runtimeDependenciesArray runtimeDependencies` (et cetera).

Right. The most important change here, at least for me, is the removal of the reference to `$__structuredAttrs`, i.e. the `if` around the lines you mentioned:

https://github.com/NixOS/nixpkgs/blob/e20e12a9c76a453974c3e1f9434cfe14569f3f01/pkgs/build-support/setup-hooks/auto-patchelf.sh#L56-L66
