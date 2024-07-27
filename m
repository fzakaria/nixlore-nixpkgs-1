From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp service failure on hardened kernel
Date: Sat, 27 Jul 2024 20:28:46 +0000
Message-ID: <327382.c2254246634@nixpkgs.nixlore.dev>
In-Reply-To: <327382@nixpkgs.nixlore.dev>
References: <327382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327382#issuecomment-2254246634
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor I disabled debugfs and tracefs, and tested it like this:
```nix
services.ananicy = {
  enable = true;
  package = 
    let
      ananicy-cpp = (import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/pull/330488/head.tar.gz") {}).ananicy-cpp;
    in ananicy-cpp.override ({ withBpf = false; });
  rulesProvider = pkgs.ananicy-rules-cachyos;
};
```

No more errors.
