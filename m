From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.73.1 -> 0.74.0
Date: Sun, 17 Dec 2023 17:14:42 +0000
Message-ID: <275007.c1859227599@nixpkgs.nixlore.dev>
In-Reply-To: <275007@nixpkgs.nixlore.dev>
References: <275007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275007#issuecomment-1859227599
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream changelog mentions that special care need to be taken when upgrading to this version if one uses PostgreSQL 12 or older. As PostgreSQL 12 is included in 23.11 we need to think about this case. I myself are to entirely sure what to do. One possiblity would be to emit an warning when `services.postgres.package` is set to `postgresql_12` or maybe it's enough to add an entry to the nixos release notes about this. Either way I don't think we can backport this to the release branch without some possible breakage according.
