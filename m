From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildInLinuxVM: switch from 9p to virtiofs
Date: Thu, 05 Dec 2024 14:01:44 +0000
Message-ID: <362081.c2520410583@nixpkgs.nixlore.dev>
In-Reply-To: <362081@nixpkgs.nixlore.dev>
References: <362081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362081#issuecomment-2520410583
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
iff --git pkgs/build-support/vm/test.nix pkgs/build-support/vm/test.nix
ndex 50dbfeb750be..b13c4df383c2 100644
-- pkgs/build-support/vm/test.nix
++ pkgs/build-support/vm/test.nix
@ -1,5 +1,7 @@
let
  pkgs = import ../../.. { };
  pkgs = import ../../.. {
    crossSystem = { config = "aarch64-linux"; };
  };

  inherit (pkgs)
    hello
@ -19,7 +21,6 @@ in

{
```

Doesn't eval for me: `nix-build pkgs/build-support/vm/test.nix -A buildPatchelfInVM --builders ''`
