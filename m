From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Mon, 26 May 2025 05:13:41 +0000
Message-ID: <409851.c2908551649@nixpkgs.nixlore.dev>
In-Reply-To: <409851@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#issuecomment-2908551649
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.cc` is already wrong in this regard, but `stdenv` is at least grandfathered in as a weird thing.

If I see `cc`, I assume we have something like `cc = clang` or `cc = gcc`, but in fact what we have is (after simplifying) `cc = buildPackages.clang` or `cc = buildPackages.gcc`. That is unlike, for example, how `bintools` is an alias.
