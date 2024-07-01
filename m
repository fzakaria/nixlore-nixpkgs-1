From: "huwaireb" <huwaireb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift-5.8
Date: Mon, 01 Jul 2024 18:42:08 +0000
Message-ID: <320900.c2200789878@nixpkgs.nixlore.dev>
In-Reply-To: <320900@nixpkgs.nixlore.dev>
References: <320900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320900#issuecomment-2200789878
X-GitHub-Login: huwaireb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the problem was with clang, using the locally built clang instead of nixpkgs's works for Darwin at least. However, this isn't ideal as it was building just fine before a certain change, i can't pinpoint. I suspect it was merged in #316075 

You can test it out by simply exporting the CC and CXX, prior to building Swift to target the locally built clang. 

I can't dedicate enough time to this, if each time I try to test a change I have to build llvm which takes 15-25 minutes on my machine.

cc @stephank
