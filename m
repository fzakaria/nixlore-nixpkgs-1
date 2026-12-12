From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sphinx-lint: init at 1.1.0; sphinx-lint: use python3Packages.sphinx-lint
Date: Sat, 12 Dec 2026 13:21:16 +0000
Message-ID: <592731.c7652317642@nixpkgs.nixlore.dev>
In-Reply-To: <592731@nixpkgs.nixlore.dev>
References: <592731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592731#issuecomment-7652317642
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe you'd like to add a package for it in this PR too?

Thank you for the offer. Zephyr is not a single package. It has two parts: a source tree that `west` manages (Zephyr and its modules, pinned by a manifest), and the Zephyr SDK with toolchains for many architectures. Each project selects its own versions of both. nixpkgs already has `python3Packages.west`, and [nix-community/zephyr-nix](https://github.com/nix-community/zephyr-nix) supplies the SDK and a Python environment built from the Zephyr requirements files with `python3.withPackages`.

What nixpkgs can do is to make all the Zephyr Python requirements available in `python3Packages`, so that zephyr-nix does not have to keep its own copies. Some of them are available only as applications. This PR fixes `sphinx-lint`. I will send separate PRs for `gcovr` and `gitlint-core` with the same `toPythonApplication` pattern, and I will ping you on them. #592738 (spsdk-pyocd) and #592744 (canopen) fix two more.

I also rebased on master and added the bump to 1.1.0 in a separate commit.
