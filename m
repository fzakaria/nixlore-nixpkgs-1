From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell binaries with excessive closure sizes on aarch64-darwin
Date: Sun, 09 Jun 2024 22:34:04 +0000
Message-ID: <318013.c2156819571@nixpkgs.nixlore.dev>
In-Reply-To: <318013@nixpkgs.nixlore.dev>
References: <318013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318013#issuecomment-2156819571
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: If you're just trying to get it done, these instructions are easier and more helpful: https://github.com/NixOS/nixpkgs/pull/304352#issuecomment-2059998374

I've opened https://github.com/NixOS/nix/pull/10877 to make this easier to analyze.
Worth a try it, especially if you have no idea what to even look for, but if you're running a `nix-daemon` you'll have to run e.g. `sudo nix run github:hercules-ci/nix/report-forbidden-path-as-chain build <your actual thing>`, with `sudo` so that the freshly built Nix will build on its own instead of letting the old daemon do it.
