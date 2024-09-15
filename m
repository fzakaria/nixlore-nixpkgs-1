From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] haskellPackages: update hackage
Date: Sun, 15 Sep 2024 10:47:03 +0000
Message-ID: <339272.c2351531658@nixpkgs.nixlore.dev>
In-Reply-To: <339272@nixpkgs.nixlore.dev>
References: <339272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339272#issuecomment-2351531658
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect claims [cd31b04](https://github.com/NixOS/nixpkgs/commit/cd31b044130aa79baf368c5c3adb799cf5e3f00b) is the first bad commit which is kind of bizarre.

This is beginning to make sense: The built GHCs now retain a reference to the binary GHC used for stage0 in the rpaths of the executables. Whether this is responsible for the segfault I'm not sure about yet. We should get rid of them either way.

Edit: This seems likely the cause! 9.6.6 is the only compiler that will incur this erroneous reference via the rpath. GHC 9.4 and 9.8 are unaffected.
