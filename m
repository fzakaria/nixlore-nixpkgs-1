From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg1orig: drop, perlPackages.GnuPG: drop
Date: Thu, 07 Aug 2025 14:22:27 +0000
Message-ID: <372786.c3164414391@nixpkgs.nixlore.dev>
In-Reply-To: <372786@nixpkgs.nixlore.dev>
References: <372786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372786#issuecomment-3164414391
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GnuPG 1.4 is the only way to decrypt files encrypted with PGP 2.0 style key.  Quoting from https://gnupg.org/faq/whats-new-in-2.1.html#nopgp2 :

> There is one use case where PGP-2 keys may still be required: For existing encrypted data. We suggest to keep a version of GnuPG 1.4 around which still has support for these keys (it might be required to use the --allow-weak-digest-algos option). A better solution is to re-encrypt the data using a modern key. 

Yes I know these keys are obsolete, but if you are pulling data out of an archive, you still want access to the software needed to decrypt it.

I suggest reverting this change.
