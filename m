From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libXxf86vm` will not evaluate on x86_64
Date: Tue, 09 Jan 2024 00:38:18 +0000
Message-ID: <279700.c1882067608@nixpkgs.nixlore.dev>
In-Reply-To: <279700@nixpkgs.nixlore.dev>
References: <279700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279700#issuecomment-1882067608
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case anyone else hits something like this, it turned out to be that the drv file in question was just somehow missing from my /nix/store. No idea how that happened, and `nix-store --verify --check-contents --repair` failed to fix it, telling me only that it was unfixable, which seems a little ridiculous, seeing as Nix could fairly trivially recreate the file from an evaluation. But I was able to copy it over to my nix store manually from another system https://github.com/NixOS/nix/issues/9285#issuecomment-1882042246
