From: "Golbinex" <Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stalwart-mail: webadmin improperly configured
Date: Tue, 08 Jul 2025 21:43:49 +0000
Message-ID: <411351.c3050377408@nixpkgs.nixlore.dev>
In-Reply-To: <411351@nixpkgs.nixlore.dev>
References: <411351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411351#issuecomment-3050377408
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the issue wasn't fixed because the incompatible webadmin.zip was still present in the blob storage. I had to manually remove the blob in RocksDB to force Stalwart to pull webadmin.zip again.
`nix-shell -p rocksdb.tools --run ldb --db=/var/lib/stalwart-mail/db/ delete STALWART_WEBADMIN --column_family=t`
