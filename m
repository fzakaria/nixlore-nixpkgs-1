From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.X11XCB: fix broken dependencies
Date: Sun, 10 Mar 2024 13:22:30 +0000
Message-ID: <294728.c1987229310@nixpkgs.nixlore.dev>
In-Reply-To: <294728@nixpkgs.nixlore.dev>
References: <294728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294728#issuecomment-1987229310
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only package which directly depends on `perlPackages.X11XCB` is `i3`, and the only place where `i3` actually uses the `X11::XCB` module is the test suite, but the execution of tests in `i3` is currently disabled — probably that's why the breakage had not been noticed.
