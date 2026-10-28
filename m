From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocserv: "error in crypt()" in ocpasswd
Date: Wed, 28 Oct 2026 17:10:22 +0000
Message-ID: <333428.c6475563046@nixpkgs.nixlore.dev>
In-Reply-To: <333428@nixpkgs.nixlore.dev>
References: <333428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333428#issuecomment-6475563046
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be intentional and at most partially a bug, as those hashes have been enabled in `libxcrypt` to only allow hashes marked as strong (see: https://github.com/NixOS/nixpkgs/blob/40a52e515367712437f581353668bd99857e80da/pkgs/development/libraries/libxcrypt/default.nix#L7).

Re-enabling old hashes would be possible by replacing `libxcrypt` with `libxcrypt-legacy`  for specific programs if that is considered a good tradeoff
