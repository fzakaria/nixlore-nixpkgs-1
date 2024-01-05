From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: dynamically pick LLVM version
Date: Fri, 05 Jan 2024 11:44:03 +0000
Message-ID: <278678.c1878539131@nixpkgs.nixlore.dev>
In-Reply-To: <278678@nixpkgs.nixlore.dev>
References: <278678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278678#issuecomment-1878539131
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Fri, 5 Jan 2024, sternenseemann wrote:

> Is it completely irrelevant which LLVM version is picked?

Every llvm-ffi release supports a range of LLVM versions. llvm-ffi only 
exposes a subset of LLVM's C interface, namely the one needed by the 
higher level interface llvm-tf. E.g. llvm-ffi-16.0 supports LLVM-4 to 
LLVM-16, whereas llvm-ffi-17.0 will only support LLVM-13 to LLVM-17. You 
may choose the used LLVM version via a Cabal flag like llvm1300.
