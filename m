From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override rust toolchain since #319153
Date: Wed, 04 Sep 2024 16:00:09 +0000
Message-ID: <326112.c2329451546@nixpkgs.nixlore.dev>
In-Reply-To: <326112@nixpkgs.nixlore.dev>
References: <326112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326112#issuecomment-2329451546
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kranzes unfortunately it does not, because it still defaults to `pkgsBuildBuild.rustc` for the rustc compiler. 

I've created a reproduction here: https://github.com/bouk/nixpkgs-issue-326112

As you can see in flake.nix I'm overriding rustc and cargo to the specific nightly version I want, but when I run `nix run .#test` I get the following output:

```
Rust version: rustc 1.80.1 (3f5fd8dd4 2024-08-06) (built from a source tarball)
```

This is the rustc version that's current in nixpkgs, not the `2024-01-01` nightly I specified.

Thanks a lot for looking into this 🙏
