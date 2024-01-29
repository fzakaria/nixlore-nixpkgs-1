From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/aria2: implement 'rpcSecretFile'
Date: Mon, 29 Jan 2024 16:05:06 +0000
Message-ID: <276306.c1915022769@nixpkgs.nixlore.dev>
In-Reply-To: <276306@nixpkgs.nixlore.dev>
References: <276306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276306#issuecomment-1915022769
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously `services.aria2.enable = true;` in config used to work as expected with default `aria2rpc` password (defined in `services.aria2.rpcSecret`)
Right now there is rebuild error `error: The option 'services.aria2.rpcSecretFile' is used but not defined.`
Shouldn't this option have default value (via `writeText` or something)? For cases where keeping secrets in `/nix/store` is ok
