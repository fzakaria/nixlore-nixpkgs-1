From: "NapoleonWils0n" <NapoleonWils0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Thu, 03 Jul 2025 15:11:37 +0000
Message-ID: <386401.c3032630854@nixpkgs.nixlore.dev>
In-Reply-To: <386401@nixpkgs.nixlore.dev>
References: <386401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386401#issuecomment-3032630854
X-GitHub-Login: NapoleonWils0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Davinci Resolve 20 doesnt build for me using the unstable branch due to a hash mismtach

the issue is this line in the package.nix
which has this hash sha256-JM/V449KUEXuQmRpyQC2z9DRmID7hJ3Mnt5N6p/HOXA=

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/da/davinci-resolve/package.nix#L62

running home-manager switch gives this error using flakes

specified: sha256-JM/V449KUEXuQmRpyQC2z9DRmID7hJ3Mnt5N6p/HOXA=
got:    sha256-hL5zTxJXTzXO1tOYrrRDrUbV5HWdN+GP9SYZdvVoqBQ=

so the hash for the zip has changed but the package.nix file hasnt been updated with the new hash and so it doesnt build
