From: "s3igo" <s3igo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pet: add bash and fish shell completions
Date: Sat, 19 Apr 2025 07:57:28 +0000
Message-ID: <399954.c2816597581@nixpkgs.nixlore.dev>
In-Reply-To: <399954@nixpkgs.nixlore.dev>
References: <399954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399954#issuecomment-2816597581
X-GitHub-Login: s3igo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nixpkgs manual has an example of using cross env when it's possible: https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion-exampleusage-guarded. Maybe use that?

Is it suggesting that using `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)` as a guard is not idiomatic? I implemented it this way because similar approaches were taken in packages like [Starship](https://github.com/NixOS/nixpkgs/blob/b024ced1aac25639f8ca8fdfc2f8c4fbd66c48ef/pkgs/tools/misc/starship/default.nix#L53) and [Zellij](https://github.com/NixOS/nixpkgs/blob/b024ced1aac25639f8ca8fdfc2f8c4fbd66c48ef/pkgs/by-name/ze/zellij/package.nix#L75).
