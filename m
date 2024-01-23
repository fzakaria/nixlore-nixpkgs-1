From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Resolve mktemp and rm path statically
Date: Tue, 23 Jan 2024 13:56:00 +0000
Message-ID: <271339.c1906111572@nixpkgs.nixlore.dev>
In-Reply-To: <271339@nixpkgs.nixlore.dev>
References: <271339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271339#issuecomment-1906111572
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was this closed in favor of another PR or merged in another way? If not, may I ask why this was closed?

As I understand it this change would resolve the issue that https://github.com/NixOS/nixpkgs/pull/271159 aimed to resolve, see also https://github.com/NixOS/nixpkgs/issues/258607#issuecomment-1744465262 for another relevant thread.

I recently encountered the same issue when running a Nix provided GHC in a restricted environment on MacOS. In that case `mktemp` was not found in the restricted environment. The Nix provided GHC invokes `cc-wrapper` as part of compilation, which then fails to execute `mktemp`.

cc @avdv
