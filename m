From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {influxdb, influxdb2}: update to fix build on Rust 1.78
Date: Sun, 16 Jun 2024 07:17:25 +0000
Message-ID: <319969.c2171123056@nixpkgs.nixlore.dev>
In-Reply-To: <319969@nixpkgs.nixlore.dev>
References: <319969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319969#issuecomment-2171123056
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building tests requires building the package, which requires one of:
* native platform support
* emulation (binfmt or the like), which is far slower inherently
* cross-compilation, which requires building the `pkgsCross` toolchains and may be slower indirectly

I personally use binfmt for aarch64-linux in rare cases, but generally, and certainly for darwin, I let borgo do the work
