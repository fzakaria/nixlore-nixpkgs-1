From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage, buildPythonApplication: make doCheck default less confusing
Date: Sat, 04 May 2024 23:32:29 +0000
Message-ID: <308377.c2094501340@nixpkgs.nixlore.dev>
In-Reply-To: <308377@nixpkgs.nixlore.dev>
References: <308377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308377#issuecomment-2094501340
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh

> What is the motivation for `doCheck` to be `true` for python packages / applications opposed to it being `false` for the (majority?) of regular packages?

I haven't inspect into the reason why it is enabled by default. The design choice has been made years ago. What I'm doing in this PR is to uncover it.

Besides, defaulting `doCheck`/`doInstallCheck` `true` isn't uncommon for build helpers. Searching the codebase with regular expression `do(Install)?Check = .* or true`, we can find similar defaults in language-specific build helpers of Crystal, Go, Haskell, PHP, and Rust, aside from Python. Such defaults are sensible when there are some default checks or some arguments that, if set, would enable certain pre-defined checks.

> Also: should this information about what (`doCheck` and/or `doInstallCheck`) to use for python packages / applications find its way to the [Python-specific section of the Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#python)?

It would be great to explain them  in the Nixpkgs Manual. However, I plan to propose setting it directly via `doInstallCheck` and `installCheckPhase` to make it  less ambiguous. The documentation will be added there.
