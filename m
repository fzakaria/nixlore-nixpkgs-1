From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.SynExtend: fix build
Date: Mon, 28 Apr 2025 08:28:51 +0000
Message-ID: <401696.c2834420665@nixpkgs.nixlore.dev>
In-Reply-To: <401696@nixpkgs.nixlore.dev>
References: <401696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401696#issuecomment-2834420665
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. For me, `nix-shell -p "radianWrapper.override{ packages = with rPackages; [ SynExtend ]; }" -I nixpkgs=./` works, but `nix build ./#rPackages.SynExtend` fails. Ah, wait, once the non-flake command finalized, then flake on also succeeds. Indeed, it may be a parallel issue. I'll try.
