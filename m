From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymapper: 4.4.4 -> 4.4.5
Date: Mon, 22 Jul 2024 13:22:47 +0000
Message-ID: <328441.c2242951504@nixpkgs.nixlore.dev>
In-Reply-To: <328441@nixpkgs.nixlore.dev>
References: <328441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328441#issuecomment-2242951504
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resulting store path for the source is named something like `/nix/store/AAAAAAAAAAAAAAAA-source`, meaning neither the pname or version is a part of the store path. That make it so the hash is the sole thing that determines the store path, the rev is not a part of it. It worked on your end since the store path existed, and did not need to be rebuilt. For ofborg the tore path did not exist, causing it try and fetch the rev which resulted in a different hash
