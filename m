From: "oblique" <oblique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swift target (x86_64-pc-linux-gnu) and compiled output (x86_64-unknown-linux-gnu) does not align
Date: Thu, 16 Jan 2025 14:15:11 +0000
Message-ID: <311565.c2595842552@nixpkgs.nixlore.dev>
In-Reply-To: <311565@nixpkgs.nixlore.dev>
References: <311565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311565#issuecomment-2595842552
X-GitHub-Login: oblique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone came here because this issue in devenv, this this the solution:

```
  env.LD_LIBRARY_PATH = "${pkgs.swiftPackages.Dispatch}/lib";
  stdenv = pkgs.swift.stdenv;
```
