From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: gcc12 always first in PATH when `nix-shell -p gcc11` or `nix-shell -p gcc13`
Date: Tue, 23 Jan 2024 16:15:32 +0000
Message-ID: <283248.c1906407871@nixpkgs.nixlore.dev>
In-Reply-To: <283248@nixpkgs.nixlore.dev>
References: <283248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283248#issuecomment-1906407871
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to switch compilers, I'd suggest
- write a `shell.nix` file
- use modified stdenv, e.g. `(overrideCC stdenv gcc13).mkDerivation {...}`

Having multiple C compilers visible at once in a shell is generally asking for trouble.
