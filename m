From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zerotierone: clean up local.conf symlinks unconditionally
Date: Mon, 01 Jul 2024 15:51:36 +0000
Message-ID: <323785.c2200511775@nixpkgs.nixlore.dev>
In-Reply-To: <323785@nixpkgs.nixlore.dev>
References: <323785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323785#issuecomment-2200511775
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me as is. Any concern with someone having `local.conf` linked to somewhere else? If so maybe something like `if [[ -L "${localConfFilePath}" && "$(readlink "${localConfFilePath}")" =~ ^/nix/store.* ]]; then` makes sense on the delete :shrug: .
