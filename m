From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Sat, 04 Jan 2025 18:31:42 +0000
Message-ID: <341421.c2571377584@nixpkgs.nixlore.dev>
In-Reply-To: <341421@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#issuecomment-2571377584
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because pg_config were returning correct sharedir

Are you sure it returned the right path, though? postgresql_anonymizer seems to look for its own share dir, but wouldn't pg_config return the sharedir of the postgresql derivation - so without access to the anonymizer's files?

Making pg_config return the right paths is not easy, unfortunately :/.

> I can probably fix my usecase passing sharedir into the script.

Since we have this extension in nixpkgs, can we fix that in `ext/anonymizer.nix` somehow, so that it works out of the box?
