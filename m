From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustfmt broken on macOS Darwin with Library not loaded: @rpath/librustc_driver-fd9e092a1dc273d5.dylib
Date: Fri, 15 Dec 2023 11:30:53 +0000
Message-ID: <273920.c1857727710@nixpkgs.nixlore.dev>
In-Reply-To: <273920@nixpkgs.nixlore.dev>
References: <273920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273920#issuecomment-1857727710
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux it links correctly:

```
librustc_driver-176f96622de184df.so => /nix/store/792bs5larfnxcrhwy8cqkgky6n72grsf-rustc-1.74.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/librustc_driver-176f96622de184df.so (0x0000fffee6560000)
```

So this needs some investigation from somebody on Darwin to determine what's different about linking there, and how it ends up using the wrong path.
