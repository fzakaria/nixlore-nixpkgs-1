From: "b-fein" <b-fein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: fix typo in darwin build steps
Date: Sun, 13 Oct 2024 12:42:57 +0000
Message-ID: <348045.c2408965360@nixpkgs.nixlore.dev>
In-Reply-To: <348045@nixpkgs.nixlore.dev>
References: <348045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348045#issuecomment-2408965360
X-GitHub-Login: b-fein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you happen to know why the build is failing on [OfBorg](https://github.com/NixOS/nixpkgs/pull/348045/checks?check_run_id=31445620682)? No worries if not.

It looks like `xpc` should be part of the Apple SDK and should (maybe?) be included by default. Adding `darwin.apple_sdk.libs.xpc` explicitly as input fixes this specific build error (70a367577e213ad058943c8b118ae5ed0e3af6b1), but the [error then is somewhere in QT](https://logs.ofborg.org/?attempt_id=0a796d3c-54a5-469d-9106-37f7af59b1ae&key=nixos%2Fnixpkgs.348045)), so I reverted that change again.
