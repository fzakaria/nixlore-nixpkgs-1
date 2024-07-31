From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Wed, 31 Jul 2024 07:54:40 +0000
Message-ID: <318614.rc1698067581@nixpkgs.nixlore.dev>
In-Reply-To: <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1698067581
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh

AFAIU the main proposal here is to introduce a polymorphic primitive that can split input strings into structured arrays and keep structured inputs intact. The chosen primitive, `concatTo`, is more general and accommodates combinations of correlated  variables like `cmakeFlags` and `cmakeFlagsArray`, but, with introduction of an auxiliary variable, can effectively be used as "cast and merge".

AFAIU the way we'd use it is we'd replace conditionals such as https://github.com/NixOS/nixpkgs/blob/e20e12a9c76a453974c3e1f9434cfe14569f3f01/pkgs/build-support/setup-hooks/auto-patchelf.sh#L59 https://github.com/NixOS/nixpkgs/blob/e20e12a9c76a453974c3e1f9434cfe14569f3f01/pkgs/build-support/setup-hooks/auto-patchelf.sh#L64 ...with the simpler `concatTo runtimeDependenciesArray runtimeDependencies` (et cetera).

I recall looking for a primitive just like this recently (https://github.com/NixOS/nixpkgs/pull/297590/commits/a725317c923e2df6308f499eeb5ecbf9d35d9a25#diff-729a9eb1be81b1eb110498b0fb876255a16b50c39812fa7232a50ca53968d47eR70-R89), which to me is a validation for the approach taken in this PR
