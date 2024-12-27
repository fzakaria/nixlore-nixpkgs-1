From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 27 Dec 2024 15:33:23 +0000
Message-ID: <365057.c2563806686@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2563806686
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the Darwin toolchain is actually almost entirely LLVM except for the linker. Those issues are what would need fixing to make this a good step forward, rather than just adding additional variables that aren’t actually independent because of bugs in Nixpkgs. If we want to split up the toolchain fields then nothing downstream of `stdenv` should be reading `toolchain` at all.
