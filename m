From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acme: Add csr option
Date: Mon, 03 Feb 2025 12:41:23 +0000
Message-ID: <376334.c2630840169@nixpkgs.nixlore.dev>
In-Reply-To: <376334@nixpkgs.nixlore.dev>
References: <376334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376334#issuecomment-2630840169
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also curious as to how you have tested this so far

Yes, I am actually using this on a production server to get certificates for a mailserver and to implement DANE.
(I use nixos 24.11 and then disable the acme module and enable the acme module from my github)

> We need to work out a way to [extend the certHash](https://github.com/NixOS/nixpkgs/pull/376334/files#diff-f72bfee4e4288266759893ea9ae9b14380c9169157e61dae1a35132757b387e0R206) safely. The addition of a value to that string cannot cause existing hashes to change. Something like ${lib.optionalString (cfg.csr != null) cfg.csr} may do, but it needs to be verified. Generating a separate certDir for each csr path is pretty important to ensure the cert always matches its parent CSR.

I think with the addition I made, no existing hashes should change (since that string is not modified in that case).
