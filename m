From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acme: Add csr option
Date: Sun, 02 Feb 2025 21:38:45 +0000
Message-ID: <376334.r2588624812@nixpkgs.nixlore.dev>
In-Reply-To: <376334@nixpkgs.nixlore.dev>
References: <376334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376334#pullrequestreview-2588624812
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We need to work out a way to [extend the certHash](https://github.com/NixOS/nixpkgs/pull/376334/files#diff-f72bfee4e4288266759893ea9ae9b14380c9169157e61dae1a35132757b387e0R206) safely. The addition of a value to that string cannot cause existing hashes to change. Something like `${lib.optionalString (cfg.csr != null) cfg.csr}` may do, but it needs to be verified. Generating a separate certDir for each csr path is pretty important to ensure the cert always matches its parent CSR.

I'm also curious as to how you have tested this so far, as I would want to implement a NixOS test once this is merged.

My other comments are mostly nits.
