From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.8.1 -> 2025.12.1
Date: Fri, 11 Jul 2025 09:47:34 +0000
Message-ID: <424153.c3061560192@nixpkgs.nixlore.dev>
In-Reply-To: <424153@nixpkgs.nixlore.dev>
References: <424153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424153#issuecomment-3061560192
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cyclic dependency was caused by `cmake/` being contained in `$out`, which referenced headers in `$dev`, while `$dev` references `$out` as propagated build input.

The solution was moving `cmake/` to `$dev`, as the cmake definitions are only ever needed as development input.
