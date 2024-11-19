From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: treewide: use new cargo fetcher
Date: Tue, 19 Nov 2024 13:00:22 +0000
Message-ID: <357257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357257
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO: @emilazy suggest my script should be reviewd independently and all output should be reduced.

She has mentioned that FOD hash attack is possible.

This is a tracking issue to replace https://github.com/NixOS/nixpkgs/pull/356862.

These are from old PR:

Already done. We should run nixpkgs-review to check if some package have different Cargo.lock when building and in nixpkgs, like veloren.

I have writen a script to update it automatically.

Now It can solve:

1.
```nix
cargoLock = {
  lockFile = xxx;
  outputhahes = {xxx};
};
```

2.
```nix
cargoLock.lockFile = xxx;
cargoLock.outputHashes = {xxx};
```

Script: https://github.com/Bot-wxt1221/cargo-rename

Usage:

Compile with gcc. Make sure fetch-cargo can be exec. Exec with `a xx/pkgs/by-name/xx/xx/package.nix`

cc https://github.com/NixOS/nixpkgs/issues/327063

https://github.com/NixOS/nixpkgs/pull/349360

Step to reduce:

1. Generate a file list with `cargoLock`:
```bash
rg "cargoLock" --files-with-matches > filewithcargoLock

cat filewithcargoLock | rev | cut -d / -f 2|rev > packagename
```

2. run update-all

useFetchCargoVendor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357257
