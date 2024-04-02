From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nekoray: init at 3.26
Date: Tue, 02 Apr 2024 16:09:26 +0000
Message-ID: <300794.c2032469473@nixpkgs.nixlore.dev>
In-Reply-To: <300794@nixpkgs.nixlore.dev>
References: <300794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300794#issuecomment-2032469473
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 300794` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nekoray

Tested `vless-xtls-reality`, works as expected. The same applies to `geosite.db` (didn't try other `.db` files, but they should be fine too).
The only broken thing I found is "Scan QR Code", sadly it crashes with exception:
```
terminate called after throwing an instance of 'std::invalid_argument'
  what():  Invalid image format
```
Earlier I was using a patched nekoray binary as a workaround, it has similar problem now, but used to work before (around December 2023). Looks like some dependencies were updated, causing incompatibilities. But it is a minor feature, nothing critical.

Thank you for packaging this one!
