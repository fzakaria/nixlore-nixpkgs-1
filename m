From: "mahmoud-moursy" <mahmoud-moursy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Wed, 17 Apr 2024 10:00:29 +0000
Message-ID: <304746.c2060881665@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2060881665
X-GitHub-Login: mahmoud-moursy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a bit more research into building Limine's tools, the `--enable-*` options enable UEFI or BIOS tooling, but are NOT responsible for architectures specifically. However, they do require it if trying to enable, e.g, `uefi-x86-64`, then you need the `x86_64` toolchain. When trying to compile `bios`, that automatically pulls in `i686`. Weirdly enough, I get the same i686 error that @surfaceflinger got (that I wasn't getting before?) when building it using the `nix develop` env.
