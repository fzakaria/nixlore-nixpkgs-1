From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cs50: init at 9.4.0
Date: Sun, 25 May 2025 19:09:10 +0000
Message-ID: <410240.r2866921789@nixpkgs.nixlore.dev>
In-Reply-To: <410240@nixpkgs.nixlore.dev>
References: <410240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410240#pullrequestreview-2866921789
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[pkgs.fetchPypi]: https://noogle.dev/f/pkgs/fetchPypi "pkgs.fetchPypi - Nix function reference"
[pkgs.fetchFromGitHub]: https://noogle.dev/f/pkgs/fetchFromGitHub "pkgs.fetchFromGitHub - Nix function reference"

i would suggest to use `fetchPypi` rather than `fetchFromGitHub`.

rationale:
* it more closely matches how the upstream intends it to be used: i.e. via `pip` tool, hence from pypi.org
* it is easier to override & use old versions if need arises
* pypi website shares the `sha256` directly allowing direct hash verification as well.

^

* github is more restrictive, pypi is intended to be used this way,  hence, the implementation of `[pkgs.fetchFromGitHub]` is much more complicated to manually reproduce & diagnose, while `[pkgs.fetchPypi]` is straight forward.
* the package code is also simpler this way: no owner, repo, tag required.
