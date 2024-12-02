From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: init at 0.23.0
Date: Mon, 02 Dec 2024 08:56:47 +0000
Message-ID: <360354.c2510930583@nixpkgs.nixlore.dev>
In-Reply-To: <360354@nixpkgs.nixlore.dev>
References: <360354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360354#issuecomment-2510930583
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Version check fails on darwin (because it generates darwin bundle?) Please add `optionals`

It would probably be better to link the executable in the bundle to $out/bin, similar to [modrinth-app](https://github.com/NixOS/nixpkgs/blob/ac35b104800bff9028425fec3b6e8a41de2bbfff/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix#L65). This would also allow for `lib.getExe`/meta.mainProgram/`nix run` to work correctly on Mac
