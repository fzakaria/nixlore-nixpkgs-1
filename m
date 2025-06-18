From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnBerryDeps: "bad certificate format" error on macOS
Date: Wed, 18 Jun 2025 09:14:50 +0000
Message-ID: <415328.c2983362626@nixpkgs.nixlore.dev>
In-Reply-To: <415328@nixpkgs.nixlore.dev>
References: <415328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415328#issuecomment-2983362626
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried it on staging-next and it seems like it isn't fixed, unfortunately.

I now see that there is no `impureEnvVars = lib.fetchers.proxyImpureEnvVars` in the fetch-yarn-berry-deps fetcher, so yeah, that shouldn't really be the problem.

> Edit: `cat "$NIX_SSL_CERT_FILE"` in the fetcher's buildPhase does work (even on master).


What is the value of `$NIX_SSL_CERT_FILE` inside the builder?
