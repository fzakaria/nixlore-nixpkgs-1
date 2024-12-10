From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 1.0.0-beta.4 -> 1.0.0
Date: Tue, 10 Dec 2024 23:04:00 +0000
Message-ID: <363649.c2533160960@nixpkgs.nixlore.dev>
In-Reply-To: <363649@nixpkgs.nixlore.dev>
References: <363649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363649#issuecomment-2533160960
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failed to build on my `aarch64-linux` machine because it seems to be looking for a gpg library:
```
       >   The system library `gpg-error` required by crate `libgpg-error-sys` was not found.
       >   The file `gpg-error.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
       >   The PKG_CONFIG_PATH environment variable is not set.
```
This is happening during the check phase.

I think it's because `cargo test` brings in `dev-dependencies`, and himalaya includes itself with extra features in `dev-dependencies` [here](https://github.com/pimalaya/himalaya/blob/v1.0.0/Cargo.toml#L36):
```toml
[dev-dependencies]
himalaya = { path = ".", features = ["notmuch", "keyring", "oauth2", "pgp-gpg", "pgp-native"] }
```

I'm not sure the reason for this, so I think either that line should be removed from Cargo.toml, or we can add `doCheck = false;` since I don't think there are any tests in this crate anyway.
