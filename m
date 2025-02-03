From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Mon, 03 Feb 2025 12:45:42 +0000
Message-ID: <359496.r2589774477@nixpkgs.nixlore.dev>
In-Reply-To: <359496@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#pullrequestreview-2589774477
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nativeBuildInputs is for packages that generate source code. (And fontforge belongs in your buildInputs.

This is wrong, `nativeBuildInputs` should be used if the package is executed during the build and `buildInputs` if they will end up copied or linked into the final output or otherwise used at runtime.

See [nixpkgs-manual #ssec-stdenv-dependencies](https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies) for more info
