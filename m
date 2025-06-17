From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: avoid using unreadable inherited certificate bundle
Date: Tue, 17 Jun 2025 17:41:15 +0000
Message-ID: <401942.c2981251319@nixpkgs.nixlore.dev>
In-Reply-To: <401942@nixpkgs.nixlore.dev>
References: <401942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401942#issuecomment-2981251319
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current state is not ideal, as NIX_SSL_CERT_FILE was not originally meant to be an impure env var, but it became one in timbertson's original PR.
We didn't revert it because we don't really want to break people's setup without providing an easier alternative.
So this PR is just a band-aid fix. It just makes custom certs not work in the sandbox instead of erroring out.

Please look at the issue I opened in NixOS/nix for further details.
https://github.com/NixOS/nix/issues/12698#issue-2933377322
