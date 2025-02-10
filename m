From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_13.facetimehd
Date: Mon, 10 Feb 2025 14:34:10 +0000
Message-ID: <378198.c2648180313@nixpkgs.nixlore.dev>
In-Reply-To: <378198@nixpkgs.nixlore.dev>
References: <378198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378198#issuecomment-2648180313
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please consider changing the title so it refers to the specific kernel module `linuxKernel.packages.linux_6_13`

This is a problem with the upstream facetimehd package being not compatible with linux 6.13 yet. The kernel module needs to explicitly import an additional header, as the interface changed. The 6.12 and prior are not affected by this and can still be used

See https://github.com/patjak/facetimehd/pull/304

Although similiar, this is not the same problem as #280306, which should probably be considered resolved as 6.7 is EOL either way.
