From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: Update `cfg.package` assertion
Date: Sun, 12 Nov 2023 22:17:37 +0000
Message-ID: <267037.c1807260146@nixpkgs.nixlore.dev>
In-Reply-To: <267037@nixpkgs.nixlore.dev>
References: <267037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267037#issuecomment-1807260146
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having a warning against using this with `sudo-rs` makes sense since `sudo-rs` is explicitly not trying to be fully compatible with `sudo`, and it has its own module already. I don't know that extending that to *any* package with the "wrong" `pname` makes sense, since I can see valid reasons for someone wanting to do this without it causing any issues. Example: let's say that someone wants to use a compatible `sudo` fork which uses a different `pname`. I don't think it would make sense to make it difficult to use it.

So +1 to the part pointing to the `sudo-rs` module, -0.5 to the switch from a blocklist to an allowlist. WDYT?
