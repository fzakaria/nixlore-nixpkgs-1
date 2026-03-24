From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_megacmd_1.7.0_=E2=86=92_2.0.0?=
Date: Tue, 24 Mar 2026 21:11:21 +0000
Message-ID: <380258.c4121387075@nixpkgs.nixlore.dev>
In-Reply-To: <380258@nixpkgs.nixlore.dev>
References: <380258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380258#issuecomment-4121387075
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I think I got it to build on Linux. I still need a bit more testing on macOS, and then I'll open a PR.

The problem about cryptopp is that its pkg-config file is called `libcryptopp.pc`, but the CMake script is looking for `libcrypto++.pc`. This is actually a historical problem: the upstream of cryptopp initially does not provide a pkg-config file, so package maintainers did some work to provide it. It just so happens that different distros chose different names: Debian chose `libcrypto++.pc`, and Fedora chose `libcryptopp.pc`. The upstream later added the make target for the pkg-config file and chose the latter name, which is why it has the latter name in nixpkgs. See also weidai11/cryptopp#133.
