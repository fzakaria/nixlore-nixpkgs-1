From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Sat, 15 Feb 2025 16:27:37 +0000
Message-ID: <381975.c2660992580@nixpkgs.nixlore.dev>
In-Reply-To: <381975@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#issuecomment-2660992580
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like umu also has [some tests](https://github.com/Open-Wine-Components/umu-launcher/tree/main/tests), mostly in the form of shell scripts. I don't want to block this PR on it, but it'd be nice for those to also be part of the package.

Looking at the CI workflows, most are run in the [e2e workflow](https://github.com/Open-Wine-Components/umu-launcher/blob/main/.github/workflows/e2e.yml), while `umu_test.py` and `umu_test_plugins.py` are also run by the [umu-python workflow](https://github.com/Open-Wine-Components/umu-launcher/blob/main/.github/workflows/umu-python.yml).

My first thought is that some tests should be included in the package build, and if some of the other tests are more intensive they can be `passthru.tests` packages.
