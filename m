From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: re-fetch upon version changes
Date: Sat, 23 Mar 2024 14:44:20 +0000
Message-ID: <294068.c2016513916@nixpkgs.nixlore.dev>
In-Reply-To: <294068@nixpkgs.nixlore.dev>
References: <294068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294068#issuecomment-2016513916
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Similar changes were rejected previously: [#59858 (review)](https://github.com/NixOS/nixpkgs/pull/59858#pullrequestreview-228547045)

@lheckemann Thanks a lot for this information!

Things have changed a lot this five years. We don't even have `stdenv.mkDerivation` and `<pkg>.overrideAttrs` taking `finalAttrs` back then. As Nixpkgs Manual explicitly [specifies](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-sourceRoot) that `sourceRoot` must be formed using `${src.name}` for `fetchgit`-based `src` and [deprecates](https://nixos.org/manual/nixos/stable/release-notes#sec-release-23.11) the `src.name == "source"` assumption, the rejection is no longer valid.
