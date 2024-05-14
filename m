From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Tue, 14 May 2024 08:34:01 +0000
Message-ID: <304812.rc1599609307@nixpkgs.nixlore.dev>
In-Reply-To: <304812.patch.02c18cc8f6c5@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev> <304812.patch.02c18cc8f6c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#discussion_r1599609307
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +, darwin
> +, nix-update-script
> +, rocksdb_8_11
> +}:
> +
> +let
> +  # FIXME Missing support for rocksdb 9.X
> +  # https://github.com/stalwartlabs/mail-server/issues/407

I suggest adding some links to remember how to find the specific rocksdb version needed by stalwart:
```suggestion
# Stalwart depends on rocksdb crate:
# https://github.com/stalwartlabs/mail-server/blob/v0.8.0/crates/store/Cargo.toml#L10
# which expects a specific rocksdb versions:
# https://github.com/rust-rocksdb/rust-rocksdb/blob/v0.22.0/librocksdb-sys/Cargo.toml#L3 
```
