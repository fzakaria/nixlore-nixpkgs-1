From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to use clang to build rust packages
Date: Fri, 11 Oct 2024 12:42:01 +0000
Message-ID: <303796.c2407334694@nixpkgs.nixlore.dev>
In-Reply-To: <303796@nixpkgs.nixlore.dev>
References: <303796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303796#issuecomment-2407334694
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust and `setEnv` is what motivated https://github.com/NixOS/nixpkgs/pull/346043. Prior to that PR, it was impossible to override the SDK version of Rust packages that needed to build non-Rust code (particularly some -sys crates) because `setEnv` pulled in other clangs with the wrong SDK version (e.g., https://github.com/NixOS/nixpkgs/issues/239384).

Some of my early attempts to work around it involved turning `makeRustPlatform` into a fixed-point and allowing `rustPlatform` to be overridden, but it uses `pkgsBuildHost`, `pkgsBuildTarget`, and `pkgsTargetTarget` depending on the cross-compilation scenario. Just overriding the `stdenv` may not be enough.
