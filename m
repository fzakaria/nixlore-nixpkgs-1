From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Mon, 23 Oct 2023 16:05:25 +0000
Message-ID: <262731.c1775530545@nixpkgs.nixlore.dev>
In-Reply-To: <262731@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#issuecomment-1775530545
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... or not? any opinions?

for `systemd.tmpfiles.rules` we also don't define the filename. It gets written to `00-nixos.conf` instead. Bit confused that this wasn't doing that.

For things like `.network` files we can't do something similar as `matchConfig` is fuzzy and there is no clear way of merging them. But for `tmpfiles` I'd much rather prefer using the NixOS module system for merging .

But it seems @nikstur and I have opposing opinions on this. Perhaps we can discuss this a bit further?

I am probably easily convinced that my opinion is wrong. It's just confusing that `tmpfiles.rules` doesn't work like this ?
