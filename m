From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule: question mark in check flag causes flag to be ignored
Date: Wed, 23 Apr 2025 01:11:12 +0000
Message-ID: <400979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400979
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
buildGoModule {
  checkFlags = [ "-skip=Hello(World)?" ];
}
```

Causes `go test` to be run without the `-skip` flag. There's also no proper way to escape it such that it works properly.

It looks like it should probably be using `concatTo` here: https://github.com/NixOS/nixpkgs/blob/4efff34e927c56b20c06bd7decfe8616c294b0e5/pkgs/build-support/go/module.nix#L311

Maintainers: @kalbasit @katexochen @Mic92 @zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/400979
