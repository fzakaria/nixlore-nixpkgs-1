From: "Samyak2" <Samyak2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustfmt broken on macOS Darwin with Library not loaded: @rpath/librustc_driver-fd9e092a1dc273d5.dylib
Date: Fri, 15 Dec 2023 14:45:02 +0000
Message-ID: <273920.c1857995858@nixpkgs.nixlore.dev>
In-Reply-To: <273920@nixpkgs.nixlore.dev>
References: <273920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273920#issuecomment-1857995858
X-GitHub-Login: Samyak2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it might be because of these darwin specific prefixup commands: https://github.com/NixOS/nixpkgs/blob/fa063ba111d34d9646eb107639dc6b1c41a11830/pkgs/development/compilers/rust/rustfmt.nix#L24-L27

Changing `rustc` to `rustc-unwrapped` might work? I'll try that out.
