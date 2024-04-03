From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Wed, 03 Apr 2024 21:53:33 +0000
Message-ID: <299309.c2035665522@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2035665522
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service config will have to be updated. Using `server.address` , the new and recommended way to set the listening address, crashes Authelia. This is because the [nix options explicitly declare](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/security/authelia.nix#L164) `server.host` and `server.port`, and declaring both is invalid.
