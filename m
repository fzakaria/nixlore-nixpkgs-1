From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pkgs/by-name/[ab].+: migrate to new apple sdk
Date: Thu, 07 Nov 2024 02:48:27 +0000
Message-ID: <354097.r2419828065@nixpkgs.nixlore.dev>
In-Reply-To: <354097@nixpkgs.nixlore.dev>
References: <354097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354097#pullrequestreview-2419828065
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, looks good now! I did a survey of OpenSSL dependencies:

* `agate` uses `tokio-rustls` with `ring` and therefore shouldn’t require OpenSSL on any platform AFAIK; can you drop the `buildInputs` entirely?

* `asfa` uses `ssh2` which requires OpenSSL, so that seems fine.

* `asm-lsp` uses `reqwest` which uses native TLS by default; OpenSSL dependency should be conditioned on `!stdenv.hostPlatform.isDarwin`.

I won’t block this PR on this if you don’t feel like doing it, but it’d be nice to get these cleaned up.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
