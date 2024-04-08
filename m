From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Mon, 08 Apr 2024 04:47:29 +0000
Message-ID: <299622.c2041854943@nixpkgs.nixlore.dev>
In-Reply-To: <299622@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#issuecomment-2041854943
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding ShellCheck tests will surely cost more time to build `cmake.tests` wheh `cmake` gets rebuild. Based on my experionce, however, current CI (OfBorg) seems only build `cmake.tests` when files under `pkgs/by-name/cm/cmake` have changed.

It does sound (more than a bit) too much just to make sure that the code gets linted. I'm not going to add those tests in this PR.

To clarify, this is unrelated to the "no space left" issue on macOS OfBorg machine, as I have already removed the `shellcheck-minimal`-dependent tests. Current `cmake.tests` doesn't even depend on `cmake.outPath`.
