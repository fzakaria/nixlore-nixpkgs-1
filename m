From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git fails to fetch via curl 8.11.0
Date: Thu, 28 Nov 2024 15:00:09 +0000
Message-ID: <356114.c2506314159@nixpkgs.nixlore.dev>
In-Reply-To: <356114@nixpkgs.nixlore.dev>
References: <356114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356114#issuecomment-2506314159
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sg-qwt I think your problem is that you're pinning the nix package in your config: https://github.com/sg-qwt/nixos/blob/0f004ccefd36f302125ed2b11457624d761ee7b3/modules/profiles/common.nix#L38
> 
> You have to change the overlay to patch that one instead (or just stop pinning it/pin it to a custom derivation like `nix-patched`)

Ahh, I completely forgot I pinned nix to stable long while ago. I can confirm your patch works as expected after removing my nix pinning and solves my headache. My bad, thanks!
