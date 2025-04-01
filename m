From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add `unpacked` passthru
Date: Tue, 01 Apr 2025 23:32:18 +0000
Message-ID: <392938.c2770905953@nixpkgs.nixlore.dev>
In-Reply-To: <392938@nixpkgs.nixlore.dev>
References: <392938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392938#issuecomment-2770905953
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a problem because using it in any derivation that is built by hydra will push duplicate data to the binary cache. Just because `srcOnly` is already used a bunch doesn't mean it _should_ be. If possible I'd actively avoid using that too, if using `fetchzip` instead of `fetchurl` is a possible alternative.
