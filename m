From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2-bin: simplify updateScript
Date: Sun, 04 Aug 2024 21:11:09 +0000
Message-ID: <329752.c2267676698@nixpkgs.nixlore.dev>
In-Reply-To: <329752@nixpkgs.nixlore.dev>
References: <329752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329752#issuecomment-2267676698
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The miru one looks good, since it uses `nix-prefech-url` :+1:

This one however did not, and rather used `update-source-version` to implicitly run `nix-build . -A pcsx2-bin.src` and grab the new hash from the error output.

https://github.com/NixOS/nixpkgs/blob/50773c2ed163efdb46ecb7ac75d1c64d30351f5d/pkgs/by-name/pc/pcsx2-bin/update.sh#L8

Reverting this will not work, please submit a new update script
