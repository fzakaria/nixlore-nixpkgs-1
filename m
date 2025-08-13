From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Wed, 13 Aug 2025 18:31:44 +0000
Message-ID: <361006.c3185041660@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-3185041660
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That only applies for builds that are routed via the nix-daemon, e.g. for unprivileged users. If you are building as root you get the normal soft ulimit of 1024 and nix will not ask for more.

The actual issue is https://github.com/NixOS/nix/issues/10158.
