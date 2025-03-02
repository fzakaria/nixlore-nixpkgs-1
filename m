From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.7.4 -> 0.7.5
Date: Sun, 02 Mar 2025 00:23:28 +0000
Message-ID: <382251.c2692485402@nixpkgs.nixlore.dev>
In-Reply-To: <382251@nixpkgs.nixlore.dev>
References: <382251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382251#issuecomment-2692485402
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT the error is because the `NIX_SSL_CERT_FILE` environment variable is being inherited by the builder process, but cannot access the specified file from inside the builder, even though it's supposed to be able to...

Related issue: https://github.com/NixOS/nixpkgs/issues/385366

A possible global fix would be to not use the `cacert` hook inside the implementation of `fetchCargoVendor`, but instead hardcode the value to always be inside the nix store.

I'll send a temporary solution in a bit.
