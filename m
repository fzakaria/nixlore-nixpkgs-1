From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Partially revert: "treewide: support NIX_SSL_CERT_FILE as an impureEnvVar"
Date: Sat, 26 Apr 2025 13:12:47 +0000
Message-ID: <401917.c2832151120@nixpkgs.nixlore.dev>
In-Reply-To: <401917@nixpkgs.nixlore.dev>
References: <401917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401917#issuecomment-2832151120
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for clarifying.
I see that it uses `/tmp/netproxrc-cert.pem` as the value for the env vars, e.g. for `NIX_SSL_CERT_FILE`.
AIUI, this path is readable by all the builder users.

This is all fine and good.

However, not all people who set the `NIX_SSL_CERT_FILE` variable of the daemon set it to something readable from the builder.

AFAICT some darwin setups configure the `NIX_SSL_CERT_FILE` env var of the daemon to be something like `/etc/ssl/certs/ca-certificates.crt`, I assume via nix-darwin.

I'm not sure why.
They might just want to override the `ssl-cert-file` option of `nix.conf`.

I'm still in the process of figuring out the internals of `ssl-cert-file` and `NIX_SSL_CERT_FILE` in the nix codebase.

---

Note: the default value of `ssl-cert-file` is `/etc/ssl/certs/ca-certificates.crt`, which is not readable from the builder...., but there's some relevant linux-only logic that might make it actually readable: https://github.com/NixOS/nix/blob/3f811c237312a91cfe9314a215ebb4b159bccb23/src/libstore/unix/build/derivation-builder.cc#L1947-L1950

Not sure. As I said, still investigating
