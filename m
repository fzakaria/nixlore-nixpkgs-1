From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig-0.12.0
Date: Tue, 04 Jun 2024 10:21:39 +0000
Message-ID: <317055.c2147168408@nixpkgs.nixlore.dev>
In-Reply-To: <317055@nixpkgs.nixlore.dev>
References: <317055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317055#issuecomment-2147168408
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stddef.h` and some other headers are included with Clang and looked for relative to the binary, so they are not in `/nix/store/nvs56zadjqs7sz36vy1hnplwrzwy77y5-llvm-16.0.6-dev` but in `/nix/store/c1ib07kj7baid3s3wf5m98hcpbvgs8mk-clang-wrapper-16.0.6/resource-root/include/stddef.h` (I'm assuming the exact Clang version doesn't matter).

I'd expect the error is due to Clang packaging, not specific to Darwin but I'm not sure what the mechanism is here. I don't think adding it as an include path is the right fix.
