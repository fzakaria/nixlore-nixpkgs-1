From: "PrestonHager" <PrestonHager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Fri, 31 Jan 2025 22:32:09 +0000
Message-ID: <377405.c2628509147@nixpkgs.nixlore.dev>
In-Reply-To: <377405@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#issuecomment-2628509147
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium I was able to make most of the changes you suggested, I have a couple of questions with regards to some changes. I left comments under each suggestion, but here they are below for completeness:

1. It is an application, I've used `buildPythonApplication` instead of `buildPythonPackage`. The typical way to install the application is via pip, should the package then be referenced/placed in the python top-level packages? This way it can be installed using `python3Packages.lintrunner` instead of the package name `lintrunner`, or is this bad practice?
2. I'd like to use patches instead of a fork of the repository, but I could not get a `git diff --cached > file.patch` to work locally, probably doing something wrong. I tried using `patches = [ file.patch ];` and `cargoPatches = [ file.patch ];` but neither seemed to change the contents of the source directory. I also noticed that this would be creating a new file (Cargo.lock) rather than changing the contents of a file.
3. Since it's an application, there's no imports to check with python. It's written in rust, should I run `cargo test` under the package to ensure tests? Not quite the same as testing the installed binary, but testing the application code functionality itself.
4. I left an issue in the upstream repository, [#84](https://github.com/suo/lintrunner/issues/84). If I were to guess, it's meant to be MIT and the other one is from Cargo doing something. In the meantime, is there a dual license option we can do to specify both licenses for the nix package?

Thank you for the review and all the help!
