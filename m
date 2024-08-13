From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lc: init at 1.37.0
Date: Tue, 13 Aug 2024 00:00:51 +0000
Message-ID: <333578.c2285096419@nixpkgs.nixlore.dev>
In-Reply-To: <333578@nixpkgs.nixlore.dev>
References: <333578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333578#issuecomment-2285096419
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, there seems to be failing builds on darwin platforms. ~~and I'm not sure what's going on.~~ 
Related: https://github.com/openssl/openssl/pull/16409

> `/nix/store/hmchx96ysd0h19p7kx0w12pljkbp30j3-Libsystem-1238.60.2/include/CommonCrypto/CommonRandom.h:35:9: error: unknown type name 'CCCryptorStatus'`

Edit: I've attempted to fix this by overriding the SDK to 11.0 on darwin... I also applied a patch that fixes pkg-config files - I should probably PR this to aws-lc if this is correct.
Edit 2: The patch has been upstreamed, waiting for a release
