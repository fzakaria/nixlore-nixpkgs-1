From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustfmt broken on macOS Darwin with Library not loaded: @rpath/librustc_driver-fd9e092a1dc273d5.dylib
Date: Fri, 15 Dec 2023 06:27:59 +0000
Message-ID: <273920.c1857347986@nixpkgs.nixlore.dev>
In-Reply-To: <273920@nixpkgs.nixlore.dev>
References: <273920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273920#issuecomment-1857347986
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a very long time spent bisecting, I now know this was introduced by 8b51cdd3bea18e806e3ed63add8e19292dfc84ec (@alyssais since you authored this).

Broken in 8b51cdd3bea18e806e3ed63add8e19292dfc84ec:
```
jeremy@Jeremys-MBP nixpkgs % nix run nixpkgs/8b51cdd3bea18e806e3ed63add8e19292dfc84ec#rustfmt -- --version 
dyld[97738]: Library not loaded: @rpath/librustc_driver-fd9e092a1dc273d5.dylib
  Referenced from: <no uuid> /nix/store/imwqzd4864wz7g3jh2r6ghqggvrsc0mf-rustfmt-1.74.0/bin/rustfmt
  Reason: tried: '/nix/store/d16gx9vprzhrdqpabx7mjr2q5nma8ylg-rustc-wrapper-1.74.0/lib/librustc_driver-fd9e092a1dc273d5.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/d16gx9vprzhrdqpabx7mjr2q5nma8ylg-rustc-wrapper-1.74.0/lib/librustc_driver-fd9e092a1dc273d5.dylib' (no such file), '/nix/store/d16gx9vprzhrdqpabx7mjr2q5nma8ylg-rustc-wrapper-1.74.0/lib/librustc_driver-fd9e092a1dc273d5.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/d16gx9vprzhrdqpabx7mjr2q5nma8ylg-rustc-wrapper-1.74.0/lib/librustc_driver-fd9e092a1dc273d5.dylib' (no such file), '/usr/local/lib/librustc_driver-fd9e092a1dc273d5.dylib' (no such file), '/usr/lib/librustc_driver-fd9e092a1dc273d5.dylib' (no such file, not in dyld cache)
zsh: abort      nix run nixpkgs/8b51cdd3bea18e806e3ed63add8e19292dfc84ec#rustfmt -- --version
```
Working in c6f3c0403fd012327b69b6cd475aeee7c6ae9592 (the parent of 8b51cdd3bea18e806e3ed63add8e19292dfc84ec):
```
jeremy@Jeremys-MBP nixpkgs % nix run nixpkgs/c6f3c0403fd012327b69b6cd475aeee7c6ae9592#rustfmt -- --version
rustfmt 1.6.0-
```
