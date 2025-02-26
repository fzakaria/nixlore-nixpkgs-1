From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 26 Feb 2025 21:12:42 +0000
Message-ID: <385366.c2686209240@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2686209240
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's not using the value from the `cacert` package.

Here are the relevant lines:
https://github.com/NixOS/nixpkgs/blob/93a18509f37ad2a3b544393691be27d5c23ec269/pkgs/data/misc/cacert/setup-hook.sh#L1-L7

It will set the `NIX_SSL_CERT_FILE` to the one from `cacert`, unless you already have set the `NIX_SSL_CERT_FILE` variable.
That variable is allowed to be inherited from the user by fetchers, such as `fetchCargoVendor`.

Maybe you have the `NIX_SSL_CERT_FILE` env-var set in your environment.
Are you perhaps behind a proxy?
