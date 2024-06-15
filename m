From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: respect NIX_BUILD_CORES for image compression
Date: Sat, 15 Jun 2024 08:58:57 +0000
Message-ID: <319715.c2169225672@nixpkgs.nixlore.dev>
In-Reply-To: <319715@nixpkgs.nixlore.dev>
References: <319715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319715#issuecomment-2169225672
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite, `NIX_BUILD_CORES` is set to the value of `cores` from `nix.conf`, which by default would have the same behavior as passing `--threads=0` to the compression tools. However failing to use `NIX_BUILD_CORES` when the nix settings specifies some other value means that the machine will dedicate all cores to perform the compression, even though the user requested otherwise.
