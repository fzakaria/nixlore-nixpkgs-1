From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: systemd missing explicit openssl dependency
Date: Mon, 30 Dec 2024 21:30:38 +0000
Message-ID: <369446.c2565935899@nixpkgs.nixlore.dev>
In-Reply-To: <369446@nixpkgs.nixlore.dev>
References: <369446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369446#issuecomment-2565935899
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My reading of the meson build script (https://github.com/systemd/systemd/blob/main/meson.build#L1383) is that OpenSSL has `required: true` set specifically because of the `lib.mesonEnable "openssl"` line in the nix module.

It looks like the users of openssl are:
 * libfido2
 * resolved
 * sysupdate
 * importd
 * homed

For resolved, either OpenSSL or libgcrypt can be used for DNSSEC, and we already require libgcrypt. OpenSSL is required for dns-over-tls, though, so it may make sense to replace the libgcrypt dependency if both protocols are enabled together.
