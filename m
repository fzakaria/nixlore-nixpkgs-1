From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport 402324 to release 24.11] starship: 1.21.1 -> 1.22.1
Date: Mon, 28 Apr 2025 16:45:35 +0000
Message-ID: <402347.c2835863030@nixpkgs.nixlore.dev>
In-Reply-To: <402347@nixpkgs.nixlore.dev>
References: <402347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402347#issuecomment-2835863030
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to backport `1.23.0` with:

```nix
postPatch = ''
  substituteInPlace Cargo.toml \
    --replace-fail "[package]" ''$'cargo-features = ["edition2024"]\n[package]' \
    --replace-fail 'rust-version = "1.85"' ""
'';

env.RUSTC_BOOTSTRAP = 1;
```

_(I also tried, only keeping `--replace-fail "[package]" ''$'cargo-features = ["edition2024"]\n[package]'` or only keeping `--replace-fail 'rust-version = "1.85"' ""`)_

But was running into:

```
Caused by:
  feature `battery` includes `starship-battery` which is neither a dependency nor another feature
```

Seems like we can't backport the latest version
