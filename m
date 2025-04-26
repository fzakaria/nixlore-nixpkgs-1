From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Partially revert: "treewide: support NIX_SSL_CERT_FILE as an impureEnvVar"
Date: Sat, 26 Apr 2025 15:24:37 +0000
Message-ID: <401917.c2832315896@nixpkgs.nixlore.dev>
In-Reply-To: <401917@nixpkgs.nixlore.dev>
References: <401917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401917#issuecomment-2832315896
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I found something pretty interesting.

https://github.com/NixOS/nix/blob/3f811c237312a91cfe9314a215ebb4b159bccb23/src/libstore/unix/build/derivation-builder.cc#L1947-L1950
This code makes `caFile` (which is the value of `ssl-cert-file` but may be overridden via `NIX_SSL_CERT_FILE`) available under the path `/etc/ssl/certs/ca-certificates.crt`, (only in FODs).
(essentially, `/etc/ssl/certs/ca-certificates.crt` in the nix build sandbox is a "symlink" to `caFile` outside of the build sandbox)

This is pretty interesting.
Let's assume we're on Linux, where this logic runs.
Then, even without using any `impureEnvVars`, we could set `NIX_SSL_CERT_FILE` to just be `/etc/ssl/certs/ca-certificates.crt` and it would function correctly.
(Not saying we should do this, just an option)


Some packages, like openssl are explicitly told to use `/etc/ssl/certs/ca-certificates.crt` during runtime:
https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%2Fetc%2Fssl%2Fcerts%2Fca-certificates.crt&type=code

This probably means that openssl can function without the cacert hook, and any impure env vars. I have not check if it actually does.
