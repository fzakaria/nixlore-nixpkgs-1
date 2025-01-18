From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf with nativeMessagingHosts
Date: Sat, 18 Jan 2025 23:51:18 +0000
Message-ID: <374882.c2600304853@nixpkgs.nixlore.dev>
In-Reply-To: <374882@nixpkgs.nixlore.dev>
References: <374882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374882#issuecomment-2600304853
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be related to #374270.
Reverting 6f10797ac2628a91ab6a051fe396638c34589bb4 on master builds that expression (and fails with same error as yours without revert).
Could be in one of the things `librewolf` does differently here:
https://github.com/NixOS/nixpkgs/blob/32b1afd16bb8f3d4352aa9f2179298ea7398a28d/pkgs/top-level/all-packages.nix#L13569-L13572
