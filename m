From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.{fetchCargoVendor,importCargoLock}: support lockfile v4 escaping
Date: Tue, 07 Jan 2025 23:37:19 +0000
Message-ID: <371795.r2535569073@nixpkgs.nixlore.dev>
In-Reply-To: <371795@nixpkgs.nixlore.dev>
References: <371795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371795#pullrequestreview-2535569073
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I also verified with the reproducer from above. The following builds:

```nix
with (import (builtins.fetchTarball {
  url = "https://github.com/TomaSajt/nixpkgs/archive/cd183949171cd4eaed4cd19e38bd52b74c36ecbd.tar.gz";
  sha256 = "sha256:0a5csv2ln3bcd84x9afml2hihwa86cs5qfrmimfbcz02wqxlin35";
}) { });

let
  src = fetchFromGitHub {
    owner = "jsoo1";
    repo = "cargo-vendor-reproducer";
    rev = "main";
    hash = "sha256-7ubp31NkdfUgOv613ZCq+JzwixtoCPXw5oh7w2evxMo=";
  };
in

rustPlatform.buildRustPackage {
  name = "cargo-vendor-reproducer";
  version = "0.1.0";

  inherit src;

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes."tap-1.0.1" = "sha256-n+jLAQKNTi1S1kJMjTjyvnrPpC378Ohh+R6UyvxUluU=";
  };
}
```

Reviewed-by: jsoo1 <jsoo1@users.noreply.github.com>
