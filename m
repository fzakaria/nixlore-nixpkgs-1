From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcode-wrapper: allow xcodebuild to fail in version check
Date: Tue, 02 Jul 2024 09:59:04 +0000
Message-ID: <322641.c2202608287@nixpkgs.nixlore.dev>
In-Reply-To: <322641@nixpkgs.nixlore.dev>
References: <322641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322641#issuecomment-2202608287
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the Xcode 16 beta, the Nixpkgs `xcode-wrapper` fails to build.

`xcodebuild` does indeed return a nonzero exit code when output is piped to `head -n1`. I guess it does not handle the fact that its stdout is closed when it wants to output its second line. We could try and get Apple to fix this, but I thought this can be an acceptable fix as we don’t really care about the `xcodebuild` exit code as long as the version number it outputs is the expected one.
